import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rfi_reader/constants/theme/app_colors.dart';
import 'package:rfi_reader/constants/theme/app_style.dart';

import '../controllers/home_controller.dart';

class TagsListWidget extends GetWidget<HomeController> {
  const TagsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.tags.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.nfc, size: 64, color: AppColors.grey),
              const SizedBox(height: 16),
              Text(
                textAlign: TextAlign.center,
                controller.isReading.value
                    ? 'waiting_for_tags'.tr
                    : 'press_start_scan'.tr,
                style: TextStyle(fontSize: 16, color: AppColors.grey),
              ),
              if (!controller.isConnected.value) ...[
                const SizedBox(height: 8),
                Text(
                  'reader_not_connected'.tr,
                  style: TextStyle(fontSize: 14, color: AppColors.red),
                ),
              ],
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.only(bottom: 16),
        itemCount: controller.tags.length,
        itemBuilder: (context, index) {
          final tag = controller.tags[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.darkGreen,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
              title: Text(
                tag.epc,
                style: AppStyle.gTEestiProDisplayBold.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${'time'.tr}: ${tag.timestamp}',
                style: AppStyle.gTEestiProDisplayRegular.copyWith(
                  fontSize: 12,
                  color: AppColors.grey,
                ),
              ),
              trailing: Icon(Icons.nfc, color: AppColors.darkGreen),
            ),
          );
        },
      );
    });
  }
}
