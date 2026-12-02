import 'package:ditonton/injection.dart' as di;
import 'package:ditonton/presentation/bloc/movie/movie_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_list_blocs.dart';
import 'package:ditonton/presentation/bloc/movie/movie_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_search_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_watchlist_status_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_list_blocs.dart';
import 'package:ditonton/presentation/bloc/tv/tv_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_search_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_season_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_watchlist_status_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(di.init);

  test('should resolve every movie bloc from the locator', () {
    expect(di.locator<NowPlayingMoviesBloc>(), isA<NowPlayingMoviesBloc>());
    expect(di.locator<PopularMoviesBloc>(), isA<PopularMoviesBloc>());
    expect(di.locator<TopRatedMoviesBloc>(), isA<TopRatedMoviesBloc>());
    expect(di.locator<WatchlistMoviesBloc>(), isA<WatchlistMoviesBloc>());
    expect(di.locator<MovieSearchBloc>(), isA<MovieSearchBloc>());
    expect(di.locator<MovieDetailBloc>(), isA<MovieDetailBloc>());
    expect(
      di.locator<MovieRecommendationsBloc>(),
      isA<MovieRecommendationsBloc>(),
    );
    expect(
      di.locator<MovieWatchlistStatusBloc>(),
      isA<MovieWatchlistStatusBloc>(),
    );
  });

  test('should resolve every tv bloc from the locator', () {
    expect(di.locator<OnTheAirTvBloc>(), isA<OnTheAirTvBloc>());
    expect(di.locator<PopularTvBloc>(), isA<PopularTvBloc>());
    expect(di.locator<TopRatedTvBloc>(), isA<TopRatedTvBloc>());
    expect(di.locator<WatchlistTvBloc>(), isA<WatchlistTvBloc>());
    expect(di.locator<TvSearchBloc>(), isA<TvSearchBloc>());
    expect(di.locator<TvDetailBloc>(), isA<TvDetailBloc>());
    expect(di.locator<TvRecommendationsBloc>(), isA<TvRecommendationsBloc>());
    expect(di.locator<TvSeasonBloc>(), isA<TvSeasonBloc>());
    expect(di.locator<TvWatchlistStatusBloc>(), isA<TvWatchlistStatusBloc>());
  });
}
