import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_tv_recommendations.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class TvRecommendationsEvent extends Equatable {
  const TvRecommendationsEvent();

  @override
  List<Object> get props => [];
}

final class FetchTvRecommendations extends TvRecommendationsEvent {
  const FetchTvRecommendations(this.id);

  final int id;

  @override
  List<Object> get props => [id];
}

class TvRecommendationsBloc
    extends Bloc<TvRecommendationsEvent, RequestState<List<Tv>>> {
  TvRecommendationsBloc(this._getTvRecommendations)
    : super(const RequestEmpty()) {
    on<FetchTvRecommendations>((event, emit) async {
      emit(const RequestLoading());
      final result = await _getTvRecommendations.execute(event.id);
      emit(result.toRequestState());
    });
  }

  final GetTvRecommendations _getTvRecommendations;
}
