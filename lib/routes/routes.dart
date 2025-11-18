import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:rfi_reader/modules/home/bindings/home_binding.dart';
import 'package:rfi_reader/modules/settings/screens/language_settings_screen.dart';
import 'package:rfi_reader/modules/settings/screens/set_url_port_screen.dart';
import 'package:rfi_reader/routes/pages.dart';
import '../modules/home/screens/home_screen.dart';
import '../modules/settings/bindings/set_url_port_binding.dart';
import '../modules/settings/screens/settings_screen.dart';

class Pages {
  static const initial = Routes.home;

  static final routes = [
    GetPage(
      name: Routes.home,
      binding: HomeBinding(),
      page: () => const HomeScreen(),
    ),
    GetPage(name: Routes.settings, page: () => SettingsScreen()),
    GetPage(name: Routes.changeLanguage, page: () => LanguageSettingsScreen()),
    GetPage(
      name: Routes.setUrlPort,
      page: () => SetUrlPortScreen(),
      binding: SetUrlPortBinding(),
    ),
  ];
}
