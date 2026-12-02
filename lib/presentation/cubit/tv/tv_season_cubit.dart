import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/usecases/get_tv_season_episodes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvSeasonCubit extends Cubit<RequestState<List<Episode>>> {
  TvSeasonCubit(this._getTvSeasonEpisodes) : super(const RequestEmpty());

  final GetTvSeasonEpisodes _getTvSeasonEpisodes;

  Future<void> fetch(int tvId, int seasonNumber) async {
    emit(const RequestLoading());
    final result = await _getTvSeasonEpisodes.execute(tvId, seasonNumber);
    emit(result.toRequestState());
  }
}
