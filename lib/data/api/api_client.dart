import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../models/rfid_tag/rfid_tag.dart';
import 'auth_interceptor.dart';

part 'api_client.g.dart';

@RestApi()
@singleton
abstract class ApiClient {
  @factoryMethod
  factory ApiClient(
    AuthInterceptor authInterceptor,
    @Named('BaseDio') Dio dio,
  ) {
    dio.interceptors.add(authInterceptor);
    return _ApiClient(dio);
  }
  @POST('')
  Future<HttpResponse<void>> postRfidTags(@Body() RfidBatchRequest tags);
}

@module
abstract class ApiClientModule {
  @Named('BaseDio')
  @lazySingleton
  Dio get dio {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };
    return dio;
  }
}
