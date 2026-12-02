import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class ListEvent extends Equatable {
  const ListEvent();

  @override
  List<Object> get props => [];
}

final class FetchList extends ListEvent {
  const FetchList();
}

abstract class ListBloc<T> extends Bloc<ListEvent, RequestState<List<T>>> {
  ListBloc(Future<Either<Failure, List<T>>> Function() fetch)
    : super(RequestEmpty<List<T>>()) {
    on<FetchList>((event, emit) async {
      emit(RequestLoading<List<T>>());
      final result = await fetch();
      emit(result.toRequestState());
    });
  }
}
