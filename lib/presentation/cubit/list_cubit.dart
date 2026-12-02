import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class ListCubit<T> extends Cubit<RequestState<List<T>>> {
  ListCubit(this._fetch) : super(RequestEmpty<List<T>>());

  final Future<Either<Failure, List<T>>> Function() _fetch;

  Future<void> fetch() async {
    emit(RequestLoading<List<T>>());
    final result = await _fetch();
    emit(result.toRequestState());
  }
}
