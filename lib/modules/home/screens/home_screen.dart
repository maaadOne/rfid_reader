import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rfi_reader/constants/theme/app_colors.dart';
import 'package:rfi_reader/constants/theme/app_style.dart';
import 'package:rfi_reader/modules/home/widgets/power_card_widget.dart';
import 'package:rfi_reader/modules/home/widgets/status_card_widget.dart';
import '../../../routes/pages.dart';
import '../controllers/home_controller.dart';
import '../widgets/control_buttons_widget.dart';
import '../widgets/stats_card_widget.dart';
import '../widgets/tags_list_widget.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      appBar: AppBar(
        title: Text('RFID Reader', style: AppStyle.gTEestiProDisplayMedium),
        elevation: 5,
        backgroundColor: AppColors.yellow,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: AppColors.black),
            onPressed: () => Get.toNamed(Routes.settings),
          ),
        ],
      ),
      body: Column(
        children: [
          StatusCardWidget(),
          PowerCardWidget(),
          StatsCardWidget(),
          ControlButtonsWidget(),
          Expanded(child: TagsListWidget()),
        ],
      ),
      floatingActionButton: Obx(
        () => FloatingActionButton.extended(
          onPressed: controller.uniqueTags.isNotEmpty
              ? () => controller.sendTags()
              : null,
          icon: controller.isLoading.value ? null : Icon(Icons.send),
          label: controller.isLoading.value
              ? const Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: AppColors.darkGreen,
                      strokeWidth: 3,
                    ),
                  ),
                )
              : Text(
                  '${'send'.tr.toUpperCase()} (${controller.uniqueTags.length})',
                ),
          backgroundColor: controller.uniqueTags.isNotEmpty
              ? AppColors.darkGreen
              : AppColors.grey,
        ),
      ),
    );
  }
}
