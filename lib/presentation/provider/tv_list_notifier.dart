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

  RequestState _onTheAirState = RequestState.Empty;

  RequestState get onTheAirState => _onTheAirState;

  List<Tv> _popularTv = [];

  List<Tv> get popularTv => _popularTv;

  RequestState _popularState = RequestState.Empty;

  RequestState get popularState => _popularState;

  List<Tv> _topRatedTv = [];

  List<Tv> get topRatedTv => _topRatedTv;

  RequestState _topRatedState = RequestState.Empty;

  RequestState get topRatedState => _topRatedState;

  String _message = '';

  String get message => _message;

  Future<void> fetchOnTheAirTv() async {
    _onTheAirState = RequestState.Loading;
    notifyListeners();

    final result = await getOnTheAirTv.execute();
    result.fold(
      (failure) {
        _onTheAirState = RequestState.Error;
        _message = failure.message;
      },
      (tvList) {
        _onTheAirState = RequestState.Loaded;
        _onTheAirTv = tvList;
      },
    );
    notifyListeners();
  }

  Future<void> fetchPopularTv() async {
    _popularState = RequestState.Loading;
    notifyListeners();

    final result = await getPopularTv.execute();
    result.fold(
      (failure) {
        _popularState = RequestState.Error;
        _message = failure.message;
      },
      (tvList) {
        _popularState = RequestState.Loaded;
        _popularTv = tvList;
      },
    );
    notifyListeners();
  }

  Future<void> fetchTopRatedTv() async {
    _topRatedState = RequestState.Loading;
    notifyListeners();

    final result = await getTopRatedTv.execute();
    result.fold(
      (failure) {
        _topRatedState = RequestState.Error;
        _message = failure.message;
      },
      (tvList) {
        _topRatedState = RequestState.Loaded;
        _topRatedTv = tvList;
      },
    );
    notifyListeners();
  }
}
