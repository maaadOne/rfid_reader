import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Keys for URL and Port
const _urlKey = 'url_key';
const _portKey = 'port_key';
const _endpointKey = 'endpoint_key';
const _accessKey = 'access_key';
const _languageKey = 'language';
const _isDarkModeKey = 'isDarkMode'; // Добавлено для AppThemeService

@singleton
class SharedPreferencesService {
  SharedPreferences? _sharedPreferences;

  Future<void> initialize() async {
    _sharedPreferences = await SharedPreferences.getInstance();
  }

  void setUserLanguage(String value) =>
      _sharedPreferences?.setString(_languageKey, value);

  String? getUserLanguage() =>
      _sharedPreferences?.getString(_languageKey) ?? '';

  bool? getBool(String key) => _sharedPreferences?.getBool(key);

  Future<void>? setBool(String key, bool value) =>
      _sharedPreferences?.setBool(key, value);

  // --- URL и Порт ---

  void setUrl(String value) => _sharedPreferences?.setString(_urlKey, value);
  String getUrl() => _sharedPreferences?.getString(_urlKey) ?? '';

  void setPort(int value) => _sharedPreferences?.setInt(_portKey, value);
  int getPort() => _sharedPreferences?.getInt(_portKey) ?? 0;

  void setEndPoint(String value) =>
      _sharedPreferences?.setString(_endpointKey, value);
  String getEndPoint() => _sharedPreferences?.getString(_endpointKey) ?? '';

  void setAccessKey(String value) =>
      _sharedPreferences?.setString(_accessKey, value);
  String getAccessKey() => _sharedPreferences?.getString(_accessKey) ?? '';
}
