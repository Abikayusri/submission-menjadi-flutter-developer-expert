import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/providers/movie_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  const failure = ServerFailure('Server Failure');

  late MockGetNowPlayingMovies getNowPlayingMovies;
  late MockGetPopularMovies getPopularMovies;
  late MockGetTopRatedMovies getTopRatedMovies;
  late MockGetWatchlistMovies getWatchlistMovies;
  late MockSearchMovies searchMovies;
  late MockGetMovieDetail getMovieDetail;
  late MockGetMovieRecommendations getMovieRecommendations;
  late MockGetWatchListStatus getWatchListStatus;
  late MockSaveWatchlist saveWatchlist;
  late MockRemoveWatchlist removeWatchlist;
  late ProviderContainer container;

  setUp(() {
    getNowPlayingMovies = MockGetNowPlayingMovies();
    getPopularMovies = MockGetPopularMovies();
    getTopRatedMovies = MockGetTopRatedMovies();
    getWatchlistMovies = MockGetWatchlistMovies();
    searchMovies = MockSearchMovies();
    getMovieDetail = MockGetMovieDetail();
    getMovieRecommendations = MockGetMovieRecommendations();
    getWatchListStatus = MockGetWatchListStatus();
    saveWatchlist = MockSaveWatchlist();
    removeWatchlist = MockRemoveWatchlist();
    container = ProviderContainer.test(
      retry: (retryCount, error) => null,
      overrides: [
        getNowPlayingMoviesProvider.overrideWithValue(getNowPlayingMovies),
        getPopularMoviesProvider.overrideWithValue(getPopularMovies),
        getTopRatedMoviesProvider.overrideWithValue(getTopRatedMovies),
        getWatchlistMoviesProvider.overrideWithValue(getWatchlistMovies),
        searchMoviesProvider.overrideWithValue(searchMovies),
        getMovieDetailProvider.overrideWithValue(getMovieDetail),
        getMovieRecommendationsProvider.overrideWithValue(
          getMovieRecommendations,
        ),
        getWatchListStatusProvider.overrideWithValue(getWatchListStatus),
        saveWatchlistProvider.overrideWithValue(saveWatchlist),
        removeWatchlistProvider.overrideWithValue(removeWatchlist),
      ],
    );
  });

  // Keeps an auto-dispose provider alive while its future is awaited.
  Future<T> read<T>(ProviderListenable<Future<T>> future) {
    container.listen(future, (previous, next) {});
    return container.read(future);
  }

  final lists = {
    'now playing': (
      nowPlayingMoviesProvider.future,
      () => getNowPlayingMovies.execute(),
    ),
    'popular': (popularMoviesProvider.future, () => getPopularMovies.execute()),
    'top rated': (
      topRatedMoviesProvider.future,
      () => getTopRatedMovies.execute(),
    ),
    'watchlist': (
      watchlistMoviesProvider.future,
      () => getWatchlistMovies.execute(),
    ),
  };
  for (final MapEntry(key: name, value: (provider, call)) in lists.entries) {
    group('$name movies', () {
      test('should return movies from the use case', () async {
        when(call()).thenAnswer((_) async => Right(testMovieList));

        expect(await read(provider), testMovieList);
      });

      test('should throw the failure when the use case fails', () async {
        when(call()).thenAnswer((_) async => const Left(failure));

        await expectLater(read(provider), throwsA(failure));
      });
    });
  }

  group('movie search result', () {
    test('should return movies for the query', () async {
      when(searchMovies.execute('spiderman'))
          .thenAnswer((_) async => Right(testMovieList));

      expect(
        await read(movieSearchResultProvider('spiderman').future),
        testMovieList,
      );
    });

    test('should throw the failure when search fails', () async {
      when(searchMovies.execute('spiderman'))
          .thenAnswer((_) async => const Left(failure));

      await expectLater(
        read(movieSearchResultProvider('spiderman').future),
        throwsA(failure),
      );
    });
  });

  group('movie detail', () {
    test('should return the detail of the movie', () async {
      when(getMovieDetail.execute(1))
          .thenAnswer((_) async => Right(testMovieDetail));

      expect(await read(movieDetailProvider(1).future), testMovieDetail);
    });

    test('should throw the failure when getting detail fails', () async {
      when(getMovieDetail.execute(1))
          .thenAnswer((_) async => const Left(failure));

      await expectLater(read(movieDetailProvider(1).future), throwsA(failure));
    });
  });

  group('movie recommendations', () {
    test('should return recommendations of the movie', () async {
      when(getMovieRecommendations.execute(1))
          .thenAnswer((_) async => Right(testMovieList));

      expect(await read(movieRecommendationsProvider(1).future), testMovieList);
    });

    test(
      'should throw the failure when getting recommendations fails',
      () async {
        when(getMovieRecommendations.execute(1))
            .thenAnswer((_) async => const Left(failure));

        await expectLater(
          read(movieRecommendationsProvider(1).future),
          throwsA(failure),
        );
      },
    );
  });

  group('movie watchlist status', () {
    final provider = movieWatchlistStatusProvider(testMovieDetail.id);

    test('should load the watchlist status', () async {
      when(getWatchListStatus.execute(testMovieDetail.id))
          .thenAnswer((_) async => true);

      expect(await read(provider.future), true);
    });

    test(
      'should save the movie and refresh the status and watchlist',
      () async {
        var isAdded = false;
        when(getWatchListStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => isAdded);
        when(getWatchlistMovies.execute())
            .thenAnswer((_) async => const Right(<Movie>[]));
        when(saveWatchlist.execute(testMovieDetail)).thenAnswer((_) async {
          isAdded = true;
          return const Right('Added to Watchlist');
        });
        await read(provider.future);
        await read(watchlistMoviesProvider.future);

        final result = await container
            .read(provider.notifier)
            .add(testMovieDetail);

        expect(result, const Right<Failure, String>('Added to Watchlist'));
        expect(await read(provider.future), true);
        await read(watchlistMoviesProvider.future);
        verify(getWatchlistMovies.execute()).called(2);
      },
    );

    test('should return the failure when removing fails', () async {
      when(getWatchListStatus.execute(testMovieDetail.id))
          .thenAnswer((_) async => true);
      when(removeWatchlist.execute(testMovieDetail))
          .thenAnswer((_) async => const Left(DatabaseFailure('Failed')));
      await read(provider.future);

      final result = await container
          .read(provider.notifier)
          .remove(testMovieDetail);

      expect(result, const Left<Failure, String>(DatabaseFailure('Failed')));
      expect(await read(provider.future), true);
    });
  });
}
