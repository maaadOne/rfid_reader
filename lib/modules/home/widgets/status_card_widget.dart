import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rfi_reader/constants/theme/app_colors.dart';
import 'package:rfi_reader/constants/theme/app_dimensions.dart';
import 'package:rfi_reader/constants/theme/app_style.dart';

import '../controllers/home_controller.dart';

class StatusCardWidget extends GetWidget<HomeController> {
  const StatusCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Card(
        color: AppColors.yellow,
        margin: EdgeInsets.all(AppSpacing.medium),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(
                    controller.isConnected.value
                        ? Icons.check_circle
                        : Icons.cancel,
                    color: controller.isConnected.value
                        ? AppColors.darkGreen
                        : AppColors.red,
                    size: 32,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.isConnected.value
                              ? 'connected'.tr
                              : 'disconnected'.tr,
                          style: AppStyle.gTEestiProDisplayMedium,
                        ),
                        if (controller.deviceInfo.isNotEmpty)
                          Text(
                            controller.deviceInfo.value,
                            style: AppStyle.gTEestiProDisplayRegular.copyWith(
                              fontSize: 14,
                              color: AppColors.grey,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: controller.isReading.value
                          ? Colors.green
                          : AppColors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      controller.isReading.value
                          ? 'reading'.tr.toUpperCase()
                          : 'idle'.tr.toUpperCase(),
                      style: TextStyle(
                        color: AppColors.offWhite,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
