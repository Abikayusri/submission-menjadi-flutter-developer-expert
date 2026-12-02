import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/usecases/get_tv_season_episodes.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class TvSeasonEvent extends Equatable {
  const TvSeasonEvent();

  @override
  List<Object> get props => [];
}

final class FetchTvSeasonEpisodes extends TvSeasonEvent {
  const FetchTvSeasonEpisodes({required this.tvId, required this.seasonNumber});

  final int tvId;
  final int seasonNumber;

  @override
  List<Object> get props => [tvId, seasonNumber];
}

class TvSeasonBloc extends Bloc<TvSeasonEvent, RequestState<List<Episode>>> {
  TvSeasonBloc(this._getTvSeasonEpisodes) : super(const RequestEmpty()) {
    on<FetchTvSeasonEpisodes>((event, emit) async {
      emit(const RequestLoading());
      final result = await _getTvSeasonEpisodes.execute(
        event.tvId,
        event.seasonNumber,
      );
      emit(result.toRequestState());
    });
  }

  final GetTvSeasonEpisodes _getTvSeasonEpisodes;
}
