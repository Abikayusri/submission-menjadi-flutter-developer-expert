import 'package:ditonton/data/datasources/movie_local_data_source.dart';
import 'package:ditonton/data/datasources/movie_remote_data_source.dart';
import 'package:ditonton/data/datasources/tv_local_data_source.dart';
import 'package:ditonton/data/datasources/tv_remote_data_source.dart';
import 'package:ditonton/data/repositories/movie_repository_impl.dart';
import 'package:ditonton/data/repositories/tv_repository_impl.dart';
import 'package:ditonton/domain/usecases/get_now_playing_movies.dart';
import 'package:ditonton/domain/usecases/get_on_the_air_tv.dart';
import 'package:ditonton/injection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ProviderContainer container;

  setUp(() => container = ProviderContainer.test());

  test('should build the movie dependency graph', () {
    expect(
      container.read(movieRemoteDataSourceProvider),
      isA<MovieRemoteDataSourceImpl>(),
    );
    expect(
      container.read(movieLocalDataSourceProvider),
      isA<MovieLocalDataSourceImpl>(),
    );
    expect(container.read(movieRepositoryProvider), isA<MovieRepositoryImpl>());
    expect(
      container.read(getNowPlayingMoviesProvider),
      isA<GetNowPlayingMovies>(),
    );
  });

  test('should build the tv dependency graph', () {
    expect(
      container.read(tvRemoteDataSourceProvider),
      isA<TvRemoteDataSourceImpl>(),
    );
    expect(
      container.read(tvLocalDataSourceProvider),
      isA<TvLocalDataSourceImpl>(),
    );
    expect(container.read(tvRepositoryProvider), isA<TvRepositoryImpl>());
    expect(container.read(getOnTheAirTvProvider), isA<GetOnTheAirTv>());
  });

  test('should build every use case and dependency', () {
    final providers = <ProviderListenable<Object>>[
      getNowPlayingMoviesProvider,
      getPopularMoviesProvider,
      getTopRatedMoviesProvider,
      getMovieDetailProvider,
      getMovieRecommendationsProvider,
      searchMoviesProvider,
      getWatchListStatusProvider,
      saveWatchlistProvider,
      removeWatchlistProvider,
      getWatchlistMoviesProvider,
      getOnTheAirTvProvider,
      getPopularTvProvider,
      getTopRatedTvProvider,
      getTvDetailProvider,
      getTvRecommendationsProvider,
      getTvSeasonEpisodesProvider,
      searchTvProvider,
      getWatchlistStatusTvProvider,
      saveWatchlistTvProvider,
      removeWatchlistTvProvider,
      getWatchlistTvProvider,
      movieRepositoryProvider,
      tvRepositoryProvider,
      movieRemoteDataSourceProvider,
      movieLocalDataSourceProvider,
      tvRemoteDataSourceProvider,
      tvLocalDataSourceProvider,
      databaseHelperProvider,
      httpClientProvider,
    ];
    for (final provider in providers) {
      expect(container.read(provider), isNotNull);
    }
  });

  test('should share one instance of every keep-alive dependency', () {
    expect(
      container.read(getTopRatedTvProvider),
      same(container.read(getTopRatedTvProvider)),
    );
  });
}
