import 'dart:async';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../errors/failuer.dart';
import '../errors/network.dart';
import 'package:flutter/foundation.dart'; // for debugPrint

@injectable
class NetworkRepository {
  final NetworkInfo networkInfo;

  NetworkRepository({required this.networkInfo});

  Future<Either<Failure, T>> call<T>({
    Future<T> Function()? remoteDataFetcher,
    Future<T?> Function()? localDataFetcher,
    params,
    Future<void> Function(T)? cacheData,
  }) async {
    if (await networkInfo.isConnected && remoteDataFetcher != null) {
      try {
        final T remoteData = await remoteDataFetcher();
        if (cacheData != null) {
          await cacheData(remoteData);
        }
        return Right(remoteData);
      } catch (e, stackTrace) {
        log('❌ Network Error: $e');
        log('🧵 Stack Trace: $stackTrace');

        return Left(ServerFailure(
          message: e.toString(),
          stackTrace: stackTrace,
        ));
      }
    } else {
      try {
        final T? localData = await localDataFetcher!();
        if (localData != null) {
          return Right(localData);
        } else {
          return Left(EmptyCacheFailure());
        }
      } catch (e, stackTrace) {
        debugPrint('❌ Local Cache Error: $e');
        debugPrint('🧵 Stack Trace: $stackTrace');

        return Left(ServerFailure(
          message: e.toString(),
          stackTrace: stackTrace,
        ));
      }
    }
  }
}
