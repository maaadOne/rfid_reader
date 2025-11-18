import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart';
import '../../services/shared_preferences_service.dart';

@lazySingleton
class AppThemeService {
  final SharedPreferencesService _prefsService;
  static const String _isDarkModeKey = 'isDarkMode';

  // Внедрение зависимости через конструктор
  AppThemeService(this._prefsService);

  // Загружает значение из SharedPreferences, по умолчанию - false (Light Mode)
  bool _loadThemeFromPrefs() => _prefsService.getBool(_isDarkModeKey) ?? false;

  // Сохраняет значение в SharedPreferences
  Future<void>? _saveThemeToPrefs(bool isDarkMode) =>
      _prefsService.setBool(_isDarkModeKey, isDarkMode);

  // Геттер, возвращающий текущий ThemeMode
  ThemeMode get themeMode =>
      _loadThemeFromPrefs() ? ThemeMode.dark : ThemeMode.light;

  // Метод для переключения темы
  void switchTheme() {
    final bool isCurrentlyDarkMode = _loadThemeFromPrefs();
    final bool newIsDarkMode = !isCurrentlyDarkMode;

    // 1. Изменение темы с помощью GetX
    Get.changeThemeMode(newIsDarkMode ? ThemeMode.dark : ThemeMode.light);

    // 2. Сохранение нового состояния
    _saveThemeToPrefs(newIsDarkMode);
  }
}
