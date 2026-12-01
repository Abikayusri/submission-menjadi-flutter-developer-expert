import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv.dart';
import 'package:flutter/foundation.dart';

class WatchlistTvNotifier extends ChangeNotifier {
  final GetWatchlistTv getWatchlistTv;

  WatchlistTvNotifier({required this.getWatchlistTv});

  List<Tv> _watchlistTv = [];

  List<Tv> get watchlistTv => _watchlistTv;

  RequestState _watchlistTvState = RequestState.Empty;

  RequestState get watchlistTvState => _watchlistTvState;

  String _message = '';

  String get message => _message;

  Future<void> fetchWatchlistTv() async {
    _watchlistTvState = RequestState.Loading;
    notifyListeners();

    final result = await getWatchlistTv.execute();
    result.fold(
      (failure) {
        _watchlistTvState = RequestState.Error;
        _message = failure.message;
      },
      (tvList) {
        _watchlistTvState = RequestState.Loaded;
        _watchlistTv = tvList;
      },
    );

    notifyListeners();
  }
}
