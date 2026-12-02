import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/usecases/get_tv_season_episodes.dart';
import 'package:flutter/foundation.dart';

class TvSeasonNotifier extends ChangeNotifier {
  final GetTvSeasonEpisodes getTvSeasonEpisodes;

  TvSeasonNotifier({required this.getTvSeasonEpisodes});

  List<Episode> _episodes = [];
  List<Episode> get episodes => _episodes;

  RequestState _state = RequestState.empty;
  RequestState get state => _state;

  String _message = '';
  String get message => _message;

  Future<void> fetchEpisodes(int tvId, int seasonNumber) async {
    _state = RequestState.loading;
    notifyListeners();

    final result = await getTvSeasonEpisodes.execute(tvId, seasonNumber);
    result.fold(
      (failure) {
        _state = RequestState.error;
        _message = failure.message;
      },
      (episodes) {
        _state = RequestState.loaded;
        _episodes = episodes;
      },
    );
    notifyListeners();
  }
}
