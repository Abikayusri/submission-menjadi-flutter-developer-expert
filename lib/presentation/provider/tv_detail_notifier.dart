import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/domain/usecases/get_tv_detail.dart';
import 'package:ditonton/domain/usecases/get_tv_recommendations.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status_tv.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';
import 'package:flutter/foundation.dart';

class TvDetailNotifier extends ChangeNotifier {
  static const watchlistAddSuccessMessage = 'Added to Watchlist';
  static const watchlistRemoveSuccessMessage = 'Removed from Watchlist';

  TvDetailNotifier({
    required this.getTvDetail,
    required this.getTvRecommendations,
    required this.getWatchlistStatusTv,
    required this.saveWatchlistTv,
    required this.removeWatchlistTv,
  });

  final GetTvDetail getTvDetail;
  final GetTvRecommendations getTvRecommendations;
  final GetWatchlistStatusTv getWatchlistStatusTv;
  final SaveWatchlistTv saveWatchlistTv;
  final RemoveWatchlistTv removeWatchlistTv;

  late TvDetail _tv;
  TvDetail get tv => _tv;

  RequestState _tvState = RequestState.empty;
  RequestState get tvState => _tvState;

  List<Tv> _recommendations = [];
  List<Tv> get recommendations => _recommendations;

  RequestState _recommendationState = RequestState.empty;
  RequestState get recommendationState => _recommendationState;

  String _message = '';
  String get message => _message;

  bool _isAddedToWatchlist = false;
  bool get isAddedToWatchlist => _isAddedToWatchlist;

  String _watchlistMessage = '';
  String get watchlistMessage => _watchlistMessage;

  Future<void> fetchTvDetail(int id) async {
    _tvState = RequestState.loading;
    notifyListeners();

    final detailResult = await getTvDetail.execute(id);
    final recommendationResult = await getTvRecommendations.execute(id);

    detailResult.fold(
      (failure) {
        _tvState = RequestState.error;
        _message = failure.message;
      },
      (tv) {
        _tv = tv;
        _tvState = RequestState.loaded;
        recommendationResult.fold(
          (failure) {
            _recommendationState = RequestState.error;
            _message = failure.message;
          },
          (tvList) {
            _recommendationState = RequestState.loaded;
            _recommendations = tvList;
          },
        );
      },
    );
    notifyListeners();
  }

  Future<void> addWatchlist(TvDetail tv) =>
      _updateWatchlist(saveWatchlistTv.execute(tv), tv.id);

  Future<void> removeFromWatchlist(TvDetail tv) =>
      _updateWatchlist(removeWatchlistTv.execute(tv), tv.id);

  Future<void> loadWatchlistStatus(int id) async {
    _isAddedToWatchlist = await getWatchlistStatusTv.execute(id);
    notifyListeners();
  }

  Future<void> _updateWatchlist(
    Future<Either<Failure, String>> request,
    int id,
  ) async {
    final result = await request;
    _watchlistMessage = result.fold(
      (failure) => failure.message,
      (message) => message,
    );
    await loadWatchlistStatus(id);
  }
}
