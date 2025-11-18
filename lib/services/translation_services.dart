import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart';
import '../constants/localization/en.dart';
import '../constants/localization/ru.dart';
import '../constants/localization/tk.dart';
import '../di.dart';
import 'shared_preferences_service.dart';

@singleton
class Localization extends Translations {
  static Map<String, Map<String, String>> languageTranslations = {
    'en': {'en': 'English', 'ru': 'Russian', 'tr': 'Turkmen'},
    'ru': {'en': 'Английский', 'ru': 'Русский', 'tr': 'Туркменский'},
    'tr': {'en': 'Iňlis', 'ru': 'Rus', 'tr': 'Türkmen'},
  };
  static String getLanguageName(String languageCode, Locale currentLocale) {
    return languageTranslations[currentLocale.languageCode]?[languageCode] ??
        languageTranslations['en']![languageCode] ??
        languageCode;
  }

  static Locale fallbackLocale = () {
    String localeName = Platform.localeName;
    if (localeName.startsWith('ru')) {
      return const Locale('ru', 'RU');
    } else if (localeName.startsWith('tr')) {
      return const Locale('tr', 'TR');
    } else {
      return const Locale('en', 'US');
    }
  }();
  // static Locale? get locale => Get.deviceLocale;
  static List<String> languages = ["tr", "en", "ru"];
  static SharedPreferencesService get preferences =>
      service<SharedPreferencesService>();

  @override
  Map<String, Map<String, String>> get keys => {
    'tr_TR': tk, // Turkmen language keys
    'ru_RU': ru,
    'en_US': en,
  };

  // смена языка приложении
  static void changeLanguage(String languageCode, String countryCode) {
    final newLocale = Locale(languageCode, countryCode);
    preferences.setUserLanguage(languageCode);
    Get.updateLocale(newLocale);
  }

  // Проходим по списку поддерживаемых языков
  List<Locale> supportedLocales() {
    return languages.map((locale) {
      return fromStringToLocale(locale);
    }).toList();
  }

  // Тянем язык с SharedPrefs
  Locale getLocale() {
    String? locale = preferences.getUserLanguage();
    if (locale == null || locale.isEmpty) {
      locale = fallbackLocale.languageCode;
    }
    return fromStringToLocale(locale);
  }

  // Конвертируем String в Locale
  Locale fromStringToLocale(String locale) {
    if (locale.contains('_')) {
      return Locale(
        locale.split('_').elementAt(0),
        locale.split('_').elementAt(1),
      );
    } else {
      return Locale(locale);
    }
  }
}
