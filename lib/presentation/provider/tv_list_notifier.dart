import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_on_the_air_tv.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:flutter/foundation.dart';

class TvListNotifier extends ChangeNotifier {
  final GetOnTheAirTv getOnTheAirTv;
  final GetPopularTv getPopularTv;
  final GetTopRatedTv getTopRatedTv;

  TvListNotifier({
    required this.getTopRatedTv,
    required this.getPopularTv,
    required this.getOnTheAirTv,
  });

  List<Tv> _onTheAirTv = [];

  List<Tv> get onTheAirTv => _onTheAirTv;

  RequestState _onTheAirState = RequestState.empty;

  RequestState get onTheAirState => _onTheAirState;

  List<Tv> _popularTv = [];

  List<Tv> get popularTv => _popularTv;

  RequestState _popularState = RequestState.empty;

  RequestState get popularState => _popularState;

  List<Tv> _topRatedTv = [];

  List<Tv> get topRatedTv => _topRatedTv;

  RequestState _topRatedState = RequestState.empty;

  RequestState get topRatedState => _topRatedState;

  String _message = '';

  String get message => _message;

  Future<void> fetchOnTheAirTv() async {
    _onTheAirState = RequestState.loading;
    notifyListeners();

    final result = await getOnTheAirTv.execute();
    result.fold(
      (failure) {
        _onTheAirState = RequestState.error;
        _message = failure.message;
      },
      (tvList) {
        _onTheAirState = RequestState.loaded;
        _onTheAirTv = tvList;
      },
    );
    notifyListeners();
  }

  Future<void> fetchPopularTv() async {
    _popularState = RequestState.loading;
    notifyListeners();

    final result = await getPopularTv.execute();
    result.fold(
      (failure) {
        _popularState = RequestState.error;
        _message = failure.message;
      },
      (tvList) {
        _popularState = RequestState.loaded;
        _popularTv = tvList;
      },
    );
    notifyListeners();
  }

  Future<void> fetchTopRatedTv() async {
    _topRatedState = RequestState.loading;
    notifyListeners();

    final result = await getTopRatedTv.execute();
    result.fold(
      (failure) {
        _topRatedState = RequestState.error;
        _message = failure.message;
      },
      (tvList) {
        _topRatedState = RequestState.loaded;
        _topRatedTv = tvList;
      },
    );
    notifyListeners();
  }
}
