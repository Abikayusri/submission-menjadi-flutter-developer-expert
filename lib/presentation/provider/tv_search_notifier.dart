import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';
import 'package:flutter/foundation.dart';

class TvSearchNotifier extends ChangeNotifier {
  final SearchTv searchTv;

  TvSearchNotifier({required this.searchTv});

  List<Tv> _searchResult = [];

  List<Tv> get searchResult => _searchResult;

  RequestState _state = RequestState.empty;

  RequestState get state => _state;

  String _message = '';

  String get message => _message;

  Future<void> fetchTvSearch(String query) async {
    _state = RequestState.loading;
    notifyListeners();

    final result = await searchTv.execute(query);
    result.fold(
      (failure) {
        _state = RequestState.error;
        _message = failure.message;
      },
      (tvList) {
        _state = RequestState.loaded;
        _searchResult = tvList;
      },
    );
    notifyListeners();
  }
}
