import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/domain/usecases/get_tv_detail.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class TvDetailEvent extends Equatable {
  const TvDetailEvent();

  @override
  List<Object> get props => [];
}

final class FetchTvDetail extends TvDetailEvent {
  const FetchTvDetail(this.id);

  final int id;

  @override
  List<Object> get props => [id];
}

class TvDetailBloc extends Bloc<TvDetailEvent, RequestState<TvDetail>> {
  TvDetailBloc(this._getTvDetail) : super(const RequestEmpty()) {
    on<FetchTvDetail>((event, emit) async {
      emit(const RequestLoading());
      final result = await _getTvDetail.execute(event.id);
      emit(result.toRequestState());
    });
  }

  final GetTvDetail _getTvDetail;
}
