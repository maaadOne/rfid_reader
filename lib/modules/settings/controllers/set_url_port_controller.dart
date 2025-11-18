import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rfi_reader/di.dart';

import '../../../services/shared_preferences_service.dart';

class SetUrlPortController extends GetxController {
  SharedPreferencesService get prefsService =>
      service<SharedPreferencesService>();

  final formKey = GlobalKey<FormState>();
  final url = ''.obs;
  final port = 0.obs;
  final endpoint = ''.obs;
  final accessKey = ''.obs;

  late TextEditingController urlController;
  late TextEditingController portController;
  late TextEditingController endpointController;
  late TextEditingController accessKeyController;

  @override
  void onInit() {
    super.onInit();
    final savedUrl = prefsService.getUrl();
    final savedPort = prefsService.getPort();
    final savedEndpoint = prefsService.getEndPoint();
    final savedAccessKey = prefsService.getAccessKey();

    url.value = savedUrl;
    port.value = savedPort;
    endpoint.value = savedEndpoint;
    accessKey.value = savedAccessKey;

    urlController = TextEditingController(text: savedUrl);
    portController = TextEditingController(text: savedPort.toString());
    endpointController = TextEditingController(text: savedEndpoint);
    accessKeyController = TextEditingController(text: savedAccessKey);
  }

  @override
  void onClose() {
    urlController.dispose();
    portController.dispose();
    endpointController.dispose();
    accessKeyController.dispose();
    super.onClose();
  }

  void updateUrl(String newUrl) {
    url.value = newUrl.trim();
  }

  void updatePort(String newPortStr) {
    final newPort = int.tryParse(newPortStr.trim()) ?? 0;
    port.value = newPort;
  }

  void updateEndpoint(String newEndpoint) {
    endpoint.value = newEndpoint.trim();
  }

  void updateAccessKey(String newAccessKey) {
    accessKey.value = newAccessKey.trim();
  }

  // Основной метод сохранения
  void saveSettings() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final newUrl = urlController.text.trim();
    final newPort = int.tryParse(portController.text.trim()) ?? 0;
    final newEndpoint = endpointController.text.trim();
    final newAccessKey = accessKeyController.text.trim();
    prefsService.setUrl(newUrl);
    prefsService.setPort(newPort);
    prefsService.setEndPoint(newEndpoint);
    prefsService.setAccessKey(newAccessKey);

    url.value = newUrl;
    port.value = newPort;
    endpoint.value = newEndpoint;
    accessKey.value = newAccessKey;
    Get.back();

    Get.snackbar(
      'settings_saved'.tr,
      'URL: $newUrl, Port: $newPort, Endpoint: $newEndpoint, Access Key: $newAccessKey',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}
