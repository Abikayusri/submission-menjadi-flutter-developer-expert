import 'package:ditonton/injection.dart' as di;
import 'package:ditonton/presentation/cubit/movie/movie_detail_cubit.dart';
import 'package:ditonton/presentation/cubit/movie/movie_list_cubits.dart';
import 'package:ditonton/presentation/cubit/movie/movie_recommendations_cubit.dart';
import 'package:ditonton/presentation/cubit/movie/movie_search_cubit.dart';
import 'package:ditonton/presentation/cubit/movie/movie_watchlist_status_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_detail_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_list_cubits.dart';
import 'package:ditonton/presentation/cubit/tv/tv_recommendations_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_search_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_season_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_watchlist_status_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(di.init);

  test('should resolve every movie cubit from the locator', () {
    expect(di.locator<NowPlayingMoviesCubit>(), isA<NowPlayingMoviesCubit>());
    expect(di.locator<PopularMoviesCubit>(), isA<PopularMoviesCubit>());
    expect(di.locator<TopRatedMoviesCubit>(), isA<TopRatedMoviesCubit>());
    expect(di.locator<WatchlistMoviesCubit>(), isA<WatchlistMoviesCubit>());
    expect(di.locator<MovieSearchCubit>(), isA<MovieSearchCubit>());
    expect(di.locator<MovieDetailCubit>(), isA<MovieDetailCubit>());
    expect(
      di.locator<MovieRecommendationsCubit>(),
      isA<MovieRecommendationsCubit>(),
    );
    expect(
      di.locator<MovieWatchlistStatusCubit>(),
      isA<MovieWatchlistStatusCubit>(),
    );
  });

  test('should resolve every tv cubit from the locator', () {
    expect(di.locator<OnTheAirTvCubit>(), isA<OnTheAirTvCubit>());
    expect(di.locator<PopularTvCubit>(), isA<PopularTvCubit>());
    expect(di.locator<TopRatedTvCubit>(), isA<TopRatedTvCubit>());
    expect(di.locator<WatchlistTvCubit>(), isA<WatchlistTvCubit>());
    expect(di.locator<TvSearchCubit>(), isA<TvSearchCubit>());
    expect(di.locator<TvDetailCubit>(), isA<TvDetailCubit>());
    expect(di.locator<TvRecommendationsCubit>(), isA<TvRecommendationsCubit>());
    expect(di.locator<TvSeasonCubit>(), isA<TvSeasonCubit>());
    expect(di.locator<TvWatchlistStatusCubit>(), isA<TvWatchlistStatusCubit>());
  });
}
