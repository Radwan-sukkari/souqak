import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../errors/dio_exceptions.dart';
import 'api_consumer.dart';
import 'end_points.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;
  final int index = 0;

  DioConsumer({required this.dio}) {
    dio.options.baseUrl = EndPoints.baseUrl[index];
    dio.options.connectTimeout = const Duration(minutes: 7); // وقت الاتصال
    dio.options.receiveTimeout = const Duration(minutes: 7); // وقت الاستقبال
    dio.options.sendTimeout = const Duration(minutes: 7);
    // dio.interceptors.add(PrettyDioLogger(
    //   request: true,
    //   requestBody: true,
    //   requestHeader: true,
    //   responseBody: true,
    //   error: true,
    //
    // ));
  }

  @override
  Future delete(String path,
      {dynamic data,
      Map<String, dynamic>? queryParams,
      String? token,
      bool isFormData = false}) {
    return throwAppException(() async {
      final response = await dio.delete(path,
          options: Options(headers: {"Authorization": "Bearer $token"}),
          data: isFormData ? FormData.fromMap(data) : data,
          queryParameters: queryParams);
      return response;
    });
  }
  @override
  Future get(String path,
      {Object? data, Map<String, dynamic>? queryParams, String? token}) {
    return throwAppException(() async {
      final response = await dio.get(path,
          data: data,
          queryParameters: queryParams,
          options: Options(
              headers: {if (token != null) "Authorization": "Bearer $token"}));
      return response;
    });
  }

  @override
  Future post(String path,
      {dynamic data,
      Map<String, dynamic>? queryParams,
      String? token,
      bool isFormData = false}) {
    return throwAppException(() async {
      final response = await dio.post(path,
          options: Options(headers: {"Authorization": "Bearer $token"}),
          data: isFormData ? FormData.fromMap(data) : data,
          queryParameters: queryParams);
      return response;
    });
  }

  @override
  Future put(String path,
      {dynamic data,
      Map<String, dynamic>? queryParams,
      String? token,
      bool isFormData = false}) {
    return throwAppException(() async {
      final response = await dio.put(path,
          options: Options(headers: {"Authorization": "Bearer $token"}),
          data: isFormData ? FormData.fromMap(data) : data,
          queryParameters: queryParams);
      return response;
    });
  }
}
