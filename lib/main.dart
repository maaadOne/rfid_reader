import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'constants/theme/app_dark_theme.dart';
import 'constants/theme/app_light_theme.dart';
import 'di.dart';
import 'routes/routes.dart';
import 'services/shared_preferences_service.dart';
import 'services/translation_services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initGetIt();
  await service<SharedPreferencesService>().initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: true,
      title: 'RFID Reader',
      theme: AppLightTheme.theme,
      darkTheme: AppDarkTheme.theme,
      initialRoute: Pages.initial,
      getPages: Pages.routes,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      fallbackLocale: Localization.fallbackLocale,
      locale: Localization().getLocale(),
      supportedLocales: Localization().supportedLocales(),
      translations: Localization(),
    );
  }
}
