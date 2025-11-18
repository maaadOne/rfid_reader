import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rfi_reader/constants/theme/app_dimensions.dart';

import '../../../constants/theme/app_style.dart';
import '../controllers/home_controller.dart';

class ControlButtonsWidget extends GetWidget<HomeController> {
  const ControlButtonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.medium),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed:
                        controller.isConnected.value &&
                            !controller.isReading.value
                        ? controller.startReading
                        : null,
                    icon: Icon(Icons.play_arrow, size: AppSpacing.extraLarge),
                    label: Text(
                      'start_reading'.tr,
                      style: AppStyle.gTEestiProDisplayMedium,
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey[300],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: controller.isReading.value
                        ? controller.stopReading
                        : null,
                    icon: Icon(Icons.stop, size: AppSpacing.extraLarge),
                    label: Text(
                      'stop_reading'.tr,
                      style: AppStyle.gTEestiProDisplayMedium,
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey[300],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: controller.isConnected.value
                        ? controller.showPowerDialog
                        : null,
                    icon: const Icon(Icons.tune),
                    label: Text(
                      '${'adjust_power'.tr} (${controller.currentPower.value} dBm)',
                      style: AppStyle.gTEestiProDisplayMedium.copyWith(
                        fontSize: 16,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: controller.tags.isNotEmpty
                      ? controller.clearTags
                      : null,
                  icon: const Icon(Icons.clear_all),
                  tooltip: 'clear_tags'.tr,
                  style: IconButton.styleFrom(
                    backgroundColor: controller.tags.isNotEmpty
                        ? Colors.orange
                        : Colors.grey[300],
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
