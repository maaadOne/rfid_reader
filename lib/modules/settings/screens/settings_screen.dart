import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/theme/app_colors.dart';
import '../../../constants/theme/app_style.dart';
import '../../../routes/pages.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr, style: AppStyle.gTEestiProDisplayMedium),
        elevation: 5,
        backgroundColor: AppColors.yellow,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.language, color: AppColors.darkGreen),
            title: Text('language'.tr, style: AppStyle.gTEestiProDisplayMedium),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Get.toNamed(Routes.changeLanguage);
            },
          ),

          ListTile(
            leading: Icon(Icons.link, color: AppColors.darkGreen),
            title: Text(
              'set_url_port'.tr,
              style: AppStyle.gTEestiProDisplayMedium,
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Get.toNamed(Routes.setUrlPort);
            },
          ),
        ],
      ),
    );
  }
}
