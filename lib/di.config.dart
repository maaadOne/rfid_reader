// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'constants/theme/app_theme_service.dart' as _i425;
import 'data/api/api_client.dart' as _i625;
import 'data/api/auth_interceptor.dart' as _i800;
import 'services/shared_preferences_service.dart' as _i270;
import 'services/translation_services.dart' as _i494;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt init(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final apiClientModule = _$ApiClientModule();
  gh.factory<_i800.AuthInterceptor>(() => _i800.AuthInterceptor());
  gh.singleton<_i270.SharedPreferencesService>(
    () => _i270.SharedPreferencesService(),
  );
  gh.singleton<_i494.Localization>(() => _i494.Localization());
  gh.lazySingleton<_i425.AppThemeService>(
    () => _i425.AppThemeService(gh<_i270.SharedPreferencesService>()),
  );
  gh.lazySingleton<_i361.Dio>(
    () => apiClientModule.dio,
    instanceName: 'BaseDio',
  );
  gh.singleton<_i625.ApiClient>(
    () => _i625.ApiClient(
      gh<_i800.AuthInterceptor>(),
      gh<_i361.Dio>(instanceName: 'BaseDio'),
    ),
  );
  return getIt;
}

class _$ApiClientModule extends _i625.ApiClientModule {}
