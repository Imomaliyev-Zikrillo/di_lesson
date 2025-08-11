import 'package:dartz/dartz.dart';
import 'package:di_lesso/core/app/exceptions/app_exceptions.dart';

/// RESULTFUTURE BU -> T tipini oladi ya'ni success bo'lganda shuni qaytaradi
typedef ResultFuture<T> = Future<Either<ServerException, T>>;

typedef DataMap = Map<String, dynamic>;

typedef ListDataMap = List<DataMap>;
