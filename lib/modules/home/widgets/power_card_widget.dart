import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constants/theme/app_colors.dart';
import '../../../constants/theme/app_dimensions.dart';
import '../../../constants/theme/app_style.dart';
import '../controllers/home_controller.dart';

class PowerCardWidget extends GetWidget<HomeController> {
  const PowerCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final locale = Get.locale!.languageCode;
      final uniq = locale == 'ru' ? "дБм" : "dBm";
      return Card(
        margin: EdgeInsets.symmetric(horizontal: AppSpacing.medium),
        child: InkWell(
          onTap: controller.isConnected.value
              ? controller.showPowerDialog
              : null,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  Icons.power,
                  size: 32,
                  color: controller.isConnected.value
                      ? AppColors.yellow
                      : Colors.grey,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'rf_power'.tr,
                        style: AppStyle.gTEestiProDisplayMedium,
                      ),
                      Text(
                        '${controller.currentPower.value} $uniq',
                        style: AppStyle.gTEestiProDisplayRegular.copyWith(
                          fontSize: 14,
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                if (controller.isConnected.value)
                  Icon(Icons.edit, color: Colors.grey[400], size: 20),
              ],
            ),
          ),
        ),
      );
    });
  }
}
