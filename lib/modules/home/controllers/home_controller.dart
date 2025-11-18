import 'dart:async';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:rfi_reader/constants/theme/app_colors.dart';
import 'package:rfi_reader/constants/theme/app_style.dart';
import 'package:rfi_reader/models/tag_data.dart';
import '../../../constants/theme/app_dimensions.dart';
import '../../../data/api/api_client.dart';
import '../../../di.dart';
import '../../../models/rfid_tag/rfid_tag.dart';
import '../../../services/shared_preferences_service.dart';

class HomeController extends GetxController {
  static const platform = MethodChannel('com.yourapp.rfid/methods');
  static const eventChannel = EventChannel('com.yourapp.rfid/events');

  SharedPreferencesService get prefsService =>
      service<SharedPreferencesService>();

  final ApiClient _apiClient = service<ApiClient>();

  RxBool isConnected = false.obs;
  RxBool isReading = false.obs;
  RxList<TagData> tags = <TagData>[].obs;
  final uniqueTags = <String, TagData>{}.obs;

  var deviceInfo = ''.obs;
  var currentPower = 26.obs;

  RxBool isLoading = false.obs;

  var tempDialogPower = 26.obs;

  StreamSubscription? tagSubscription;

  final int minPower = 0;
  final int maxPower = 33;

  @override
  void onInit() {
    super.onInit();
    _initializeReader();
    _setupTagStream();
  }

  @override
  void onClose() {
    tagSubscription?.cancel();
    _disconnectReader();
    super.onClose();
  }

  Future<void> _initializeReader() async {
    try {
      deviceInfo.value = 'Android ${await _getAndroidVersion()}';

      final connected = await platform.invokeMethod('connectReader');
      isConnected.value = connected == true;

      if (isConnected.value) {
        try {
          final power = await platform.invokeMethod('getPower');
          if (power != null) {
            currentPower.value = power as int;
          }
        } catch (e) {
          debugPrint('Failed to get power: $e');
        }
        _showSnackBar('connected_to_uhf'.tr, AppColors.darkGreen);
      } else {
        _showSnackBar('failed_to_connect'.tr, AppColors.red);
      }
    } catch (e) {
      _showSnackBar('failed_to_initialize'.tr, AppColors.red);
      debugPrint('Initialization error: $e');
    }
  }

  Future<String> _getAndroidVersion() async {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    final version = androidInfo.version.release; // e.g. "16"
    final sdk = androidInfo.version.sdkInt; // e.g. 36
    final manufacturer = androidInfo.manufacturer; // e.g. "Google"
    final model = androidInfo.model; // e.g. "sdk_gphone64_arm64"
    return '$version (SDK $sdk) — $manufacturer $model';
  }

  Future<void> _disconnectReader() async {
    try {
      if (isReading.value) {
        await platform.invokeMethod('stopScan');
      }
    } catch (e) {
      debugPrint('Error disconnecting: $e');
    }
  }

  Future<void> startReading() async {
    if (!isConnected.value) {
      _showSnackBar('connect_reader_first'.tr, AppColors.yellow);
      return;
    }

    try {
      tags.clear();
      uniqueTags.clear();

      await platform.invokeMethod('startScan');

      isReading.value = true;
      _showSnackBar('started_reading_tags'.tr, AppColors.darkGreen);
    } catch (e) {
      _showSnackBar('failed_to_start_reading'.tr, AppColors.red);
      debugPrint('Start reading error: $e');
    }
  }

  Future<void> stopReading() async {
    try {
      await platform.invokeMethod('stopScan');

      isReading.value = false;
      _showSnackBar('stopped_reading_scan'.tr, AppColors.yellow);
    } catch (e) {
      _showSnackBar('failed_to_stop_reading'.tr, AppColors.red);
      debugPrint('Stop reading error: $e');
    }
  }

  void _addTag(TagData tag) {
    if (tag.epc.isEmpty) {
      debugPrint('Skipping tag with empty EPC: $tag');
      return;
    }
    tags.insert(0, tag);
    uniqueTags[tag.epc] = tag;
    if (tags.length > 100) {
      tags.removeLast();
    }
  }

  void clearTags() {
    tags.clear();
    uniqueTags.clear();
  }

  void _setupTagStream() {
    tagSubscription = eventChannel.receiveBroadcastStream().listen(
      (dynamic data) {
        if (data is String && data.isNotEmpty) {
          final tag = TagData(
            epc: data,
            rssi: 0,
            timestamp: _formatTime(DateTime.now()),
          );
          _addTag(tag);
        } else {
          debugPrint('Invalid tag data: $data');
        }
      },
      onError: (error) {
        debugPrint('Stream error: $error');
      },
      cancelOnError: false,
    );
  }

  Future<void> setPower(int power) async {
    if (!isConnected.value) {
      _showSnackBar('connect_reader_first'.tr, AppColors.yellow);
      return;
    }

    try {
      final success = await platform.invokeMethod('setPower', {'power': power});
      final locale = Get.locale!.languageCode;
      final uniq = locale == 'ru' ? "дБм" : "dBm";
      if (success == true) {
        currentPower.value = power;
        _showSnackBar('${'power_set_to'.tr} $power $uniq', AppColors.darkGreen);
      } else {
        _showSnackBar('failed_to_set_power'.tr, AppColors.red);
      }
    } catch (e) {
      debugPrint('Set power error: $e');
    }
  }

  void _showSnackBar(String message, Color color) {
    Get.snackbar(
      'rfid_status'.tr,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: color,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}:'
        '${time.second.toString().padLeft(2, '0')}';
  }

  void initDialogPower() {
    tempDialogPower.value = currentPower.value;
  }

  void updateDialogPower(int power) {
    tempDialogPower.value = power;
  }

  void showPowerDialog() {
    tempDialogPower.value = currentPower.value;
    final locale = Get.locale!.languageCode;
    final uniq = locale == 'ru' ? "дБм" : "dBm";
    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.yellow,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(
              () => Text(
                '${tempDialogPower.value} $uniq',
                style: AppStyle.gTEestiProDisplayBold,
              ),
            ),
            SizedBox(height: AppSpacing.extraSmall),

            Obx(
              () => Slider(
                value: tempDialogPower.value.toDouble(),
                min: minPower.toDouble(),
                inactiveColor: AppColors.offWhite,
                activeColor: AppColors.darkGreen,
                max: maxPower.toDouble(),
                divisions: maxPower - minPower,
                onChanged: (value) {
                  updateDialogPower(value.toInt());
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$minPower $uniq',
                  style: AppStyle.gTEestiProDisplayMediumBlue.copyWith(
                    color: AppColors.black,
                  ),
                ),
                Text(
                  '$maxPower $uniq',
                  style: AppStyle.gTEestiProDisplayMediumBlue.copyWith(
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
            Text(
              'power_control_description'.tr,
              style: TextStyle(
                fontSize: FontSizes.extraSmall,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'cancel'.tr,
              style: AppStyle.gTEestiProDisplayRegular.copyWith(
                color: AppColors.black,
                fontSize: 14,
              ),
            ),
          ),
          ElevatedButton(
            style: ButtonStyle(
              padding: WidgetStatePropertyAll(EdgeInsets.all(AppSpacing.small)),
              backgroundColor: WidgetStatePropertyAll(AppColors.darkGreen),
            ),
            onPressed: () {
              Get.back();
              setPower(tempDialogPower.value);
            },
            child: Text(
              'set_power'.tr,
              style: AppStyle.gTEestiProDisplayRegular.copyWith(
                color: AppColors.offWhite,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // SAVE
  Future<void> sendTags() async {
    if (isReading.value) {
      await stopReading();
    }

    if (uniqueTags.isEmpty) {
      _showSnackBar('no_tags_to_send'.tr, AppColors.yellow);
      return;
    }

    if (prefsService.getUrl().isEmpty ||
        prefsService.getPort() == 0 ||
        prefsService.getEndPoint().isEmpty) {
      _showSnackBar('go_to_settings'.tr, AppColors.yellow);
      return;
    }

    final RfidTagList tagsForDataKey = uniqueTags.values.map((tagData) {
      return RfidTag(epc: tagData.epc);
    }).toList();

    // --- 2. Create the new Request Model ---
    final RfidBatchRequest requestBody = RfidBatchRequest(
      tagList: tagsForDataKey,
      sender: "Handheld RFI-reader ${deviceInfo.value}",
      count: uniqueTags.length,
    );

    try {
      isLoading.value = true;

      final response = await _apiClient.postRfidTags(requestBody);
      if (response.response.statusCode == 200) {
        _showSnackBar("sent_success".tr, AppColors.darkGreen);
      } else {
        debugPrint('Failed to send tags: ${response.response.statusCode}');
      }
    } on DioException catch (e) {
      debugPrint('An error occurred: $e');
      _showSnackBar("Error: ${e.message}", AppColors.red);
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }
}
