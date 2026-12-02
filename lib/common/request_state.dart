import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:equatable/equatable.dart';

sealed class RequestState<T> extends Equatable {
  const RequestState();

  @override
  List<Object?> get props => [];
}

final class RequestEmpty<T> extends RequestState<T> {
  const RequestEmpty();
}

final class RequestLoading<T> extends RequestState<T> {
  const RequestLoading();
}

final class RequestLoaded<T> extends RequestState<T> {
  const RequestLoaded(this.data);

  final T data;

  @override
  List<Object?> get props => [data];
}

final class RequestError<T> extends RequestState<T> {
  const RequestError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

extension RequestResult<T> on Either<Failure, T> {
  RequestState<T> toRequestState() => fold(
    (failure) => RequestError<T>(failure.message),
    (data) => RequestLoaded<T>(data),
  );
}
