import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';

extension EitherFuture<T> on Future<Either<Failure, T>> {
  // Providers report errors through AsyncError, so a Left is rethrown.
  Future<T> orThrow() async =>
      (await this).fold((failure) => throw failure, (data) => data);
}

String errorMessage(Object error) =>
    error is Failure ? error.message : error.toString();
