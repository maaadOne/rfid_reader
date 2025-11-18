import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rfi_reader/constants/theme/app_colors.dart';
import 'package:rfi_reader/constants/theme/app_dimensions.dart';
import 'package:rfi_reader/constants/theme/app_style.dart';
import 'package:rfi_reader/modules/home/controllers/home_controller.dart';

import '../../../routes/pages.dart';

class StatsCardWidget extends GetWidget<HomeController> {
  const StatsCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.small,
          vertical: AppSpacing.small,
        ),
        child: Row(
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        '${controller.tags.length}',
                        style: AppStyle.gTEestiProDisplayHeading.copyWith(
                          color: AppColors.yellow,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'total_reads'.tr,
                        style: AppStyle.gTEestiProDisplayMedium.copyWith(
                          color: AppColors.yellow,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  if (controller.uniqueTags.isNotEmpty) {
                    Get.toNamed(
                      Routes.uniqueTags,
                      arguments: controller.uniqueTags,
                    );
                  }
                },
                child: Card(
                  // color: AppColors.offWhite,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${controller.uniqueTags.length}',
                          style: AppStyle.gTEestiProDisplayHeading.copyWith(
                            color: AppColors.darkGreen,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'unique_reads'.tr,
                          style: AppStyle.gTEestiProDisplayMedium.copyWith(
                            color: AppColors.darkGreen,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
