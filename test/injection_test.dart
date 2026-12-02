import 'package:ditonton/injection.dart' as di;
import 'package:ditonton/presentation/provider/movie_detail_notifier.dart';
import 'package:ditonton/presentation/provider/movie_list_notifier.dart';
import 'package:ditonton/presentation/provider/movie_search_notifier.dart';
import 'package:ditonton/presentation/provider/popular_movies_notifier.dart';
import 'package:ditonton/presentation/provider/top_rated_movies_notifier.dart';
import 'package:ditonton/presentation/provider/watchlist_movie_notifier.dart';
import 'package:ditonton/presentation/provider/tv_detail_notifier.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:ditonton/presentation/provider/tv_search_notifier.dart';
import 'package:ditonton/presentation/provider/tv_season_notifier.dart';
import 'package:ditonton/presentation/provider/watchlist_tv_notifier.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(di.init);

  test('should resolve every movie notifier from the locator', () {
    expect(di.locator<MovieListNotifier>(), isA<MovieListNotifier>());
    expect(di.locator<MovieDetailNotifier>(), isA<MovieDetailNotifier>());
    expect(di.locator<MovieSearchNotifier>(), isA<MovieSearchNotifier>());
    expect(di.locator<PopularMoviesNotifier>(), isA<PopularMoviesNotifier>());
    expect(di.locator<TopRatedMoviesNotifier>(), isA<TopRatedMoviesNotifier>());
    expect(di.locator<WatchlistMovieNotifier>(), isA<WatchlistMovieNotifier>());
  });

  test('should resolve every tv notifier from the locator', () {
    expect(di.locator<TvListNotifier>(), isA<TvListNotifier>());
    expect(di.locator<TvDetailNotifier>(), isA<TvDetailNotifier>());
    expect(di.locator<TvSeasonNotifier>(), isA<TvSeasonNotifier>());
    expect(di.locator<TvSearchNotifier>(), isA<TvSearchNotifier>());
    expect(di.locator<WatchlistTvNotifier>(), isA<WatchlistTvNotifier>());
  });
}
