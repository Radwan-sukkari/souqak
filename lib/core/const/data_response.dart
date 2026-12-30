import 'package:dartz/dartz.dart';

import '../errors/failuer.dart';

typedef DataResponse<T> = Future<Either<Failure, T>>;
