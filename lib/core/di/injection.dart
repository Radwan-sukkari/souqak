import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:ur_comfort_app/core/di/injection.config.dart';



final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
void configureDependencies() => getIt.init();

@module
abstract class AppModule {
  BaseOptions get dioOption => BaseOptions(
        connectTimeout: const Duration(seconds: 90),
        receiveTimeout: const Duration(seconds: 90),
        sendTimeout: const Duration(seconds: 90),
        headers: <String, String>{
          HttpHeaders.acceptHeader: 'application/json',
        },
      );

  @singleton
  Logger get logger => Logger();



  @lazySingleton
  Dio dio(BaseOptions option, Logger logger) {
    final dio = Dio(option);

    (dio.httpClientAdapter as IOHttpClientAdapter).onHttpClientCreate =
        (client) {
      client.findProxy = (uri) => "DIRECT";
      client.connectionTimeout = const Duration(seconds: 30);
      client.badCertificateCallback = (cert, host, port) => true;
      return client;
    };

    dio.interceptors.addAll([
      InterceptorsWrapper(
        onRequest:
            (RequestOptions options, RequestInterceptorHandler handler) async {
          logger.i("📤 Sending Request: ${options.uri} ");

          return handler.next(options);
        },
        onResponse:
            (Response response, ResponseInterceptorHandler handler) async {
          logger.i("✅ Response: ${response.statusCode} - ${response.data}");
          return handler.next(response);
        },
        onError: (DioException e, ErrorInterceptorHandler handler) async {
          logger.e("❌ Dio Error: ${e.message}");
          return handler.next(e);
        },
      ),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: true,
        error: true,
        compact: false,
        maxWidth: 120,
      ),
    ]);

    return dio;
  }
}
