import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constants/theme/app_colors.dart';
import '../../../constants/theme/app_style.dart';
import '../../../services/translation_services.dart';

class LanguageSettingsScreen extends StatefulWidget {
  const LanguageSettingsScreen({super.key});

  @override
  State<LanguageSettingsScreen> createState() => _LanguageSettingsScreenState();
}

class _LanguageSettingsScreenState extends State<LanguageSettingsScreen> {
  @override
  Widget build(BuildContext context) {
    Locale currentLocale = Get.locale!;
    return Scaffold(
      appBar: AppBar(
        elevation: 5,
        backgroundColor: AppColors.yellow,
        title: Text(
          'change_language'.tr,
          style: AppStyle.gTEestiProDisplayMedium,
        ),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: ListView.builder(
          itemCount: Localization.languages.length,
          itemBuilder: (context, index) {
            var languageCode = Localization.languages.elementAt(index);
            var languageName = Localization.getLanguageName(
              languageCode,
              currentLocale,
            );

            return RadioListTile<String>(
              title: Padding(
                padding: EdgeInsets.only(top: 3.0),
                child: Text(
                  languageName,
                  style: AppStyle.gTEestiProDisplayMedium.copyWith(
                    color: currentLocale.languageCode == languageCode
                        ? AppColors.darkGreen
                        : AppColors.black,
                    fontSize: 16,
                  ),
                ),
              ),
              activeColor: AppColors.darkGreen,
              groupValue: currentLocale.languageCode,
              value: languageCode,
              onChanged: (value) {
                setState(() {
                  Localization.changeLanguage(value!, value);
                });
              },
            );
          },
        ),
      ),
    );
  }
}
