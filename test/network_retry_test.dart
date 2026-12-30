import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ur_comfort_app/core/errors/dio_exceptions.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  DioException failure(DioExceptionType type, {Object? error}) =>
      DioException(requestOptions: RequestOptions(), type: type, error: error);

  /// Makes a request that fails with [failures] in order, then answers.
  Future<int> triesFor(List<Exception> failures) async {
    var tries = 0;
    await throwAppException(() {
      tries++;
      if (tries <= failures.length) throw failures[tries - 1];
      return 'answer';
    }, retryDelay: Duration.zero);
    return tries;
  }

  test('a request that times out is sent again', () async {
    expect(await triesFor([failure(DioExceptionType.connectionTimeout)]), 2);
  });

  test('a request that finds no network is sent again', () async {
    expect(
      await triesFor([
        failure(DioExceptionType.connectionError, error: const SocketException('offline')),
        const SocketException('offline'),
      ]),
      3,
    );
  });

  test('it gives up after two more tries', () async {
    var tries = 0;
    await expectLater(
      throwAppException(() {
        tries++;
        throw failure(DioExceptionType.receiveTimeout);
      }, retryDelay: Duration.zero),
      throwsA(isA<DioException>()),
    );
    expect(tries, 3);
  });

  test('a request the server refused is not sent again', () async {
    var tries = 0;
    await expectLater(
      throwAppException(() {
        tries++;
        throw failure(DioExceptionType.badResponse);
      }, retryDelay: Duration.zero),
      throwsA(isA<DioException>()),
    );
    expect(tries, 1);
  });
}
