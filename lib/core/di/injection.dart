import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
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

  @lazySingleton
  Dio dio(BaseOptions option) {
    final dio = Dio(option);

    if (kDebugMode) {
      // Headers and bodies stay out of the log: they can carry the user's token.
      dio.interceptors.add(PrettyDioLogger(responseBody: false));
    }

    return dio;
  }
}
