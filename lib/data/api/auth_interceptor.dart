import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../di.dart';
import '../../services/shared_preferences_service.dart';

@injectable
class AuthInterceptor extends Interceptor {
  SharedPreferencesService get prefsService =>
      service<SharedPreferencesService>();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final url = prefsService.getUrl();
    final port = prefsService.getPort();
    final endpoint = prefsService.getEndPoint();
    const protocol = 'https';

    if (url.isEmpty || port == 0 || endpoint.isEmpty) {
      return handler.reject(
        DioException(
          requestOptions: options,
          error: 'API Configuration is missing in SharedPreferences.',
          type: DioExceptionType.unknown,
        ),
      );
    }

    options.baseUrl = '$protocol://$url:$port';
    options.path = endpoint;
    options.headers['Content-Type'] = 'application/json';

    final accessKey = prefsService.getAccessKey();
    if (accessKey.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $accessKey';
    }
    super.onRequest(options, handler);
  }
}
