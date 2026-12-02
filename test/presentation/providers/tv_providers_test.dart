import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/providers/tv_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_tv_objects.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  const failure = ServerFailure('Server Failure');

  late MockGetOnTheAirTv getOnTheAirTv;
  late MockGetPopularTv getPopularTv;
  late MockGetTopRatedTv getTopRatedTv;
  late MockGetWatchlistTv getWatchlistTv;
  late MockSearchTv searchTv;
  late MockGetTvDetail getTvDetail;
  late MockGetTvRecommendations getTvRecommendations;
  late MockGetWatchlistStatusTv getWatchlistStatusTv;
  late MockGetTvSeasonEpisodes getTvSeasonEpisodes;
  late MockSaveWatchlistTv saveWatchlistTv;
  late MockRemoveWatchlistTv removeWatchlistTv;
  late ProviderContainer container;

  setUp(() {
    getOnTheAirTv = MockGetOnTheAirTv();
    getPopularTv = MockGetPopularTv();
    getTopRatedTv = MockGetTopRatedTv();
    getWatchlistTv = MockGetWatchlistTv();
    searchTv = MockSearchTv();
    getTvDetail = MockGetTvDetail();
    getTvRecommendations = MockGetTvRecommendations();
    getWatchlistStatusTv = MockGetWatchlistStatusTv();
    getTvSeasonEpisodes = MockGetTvSeasonEpisodes();
    saveWatchlistTv = MockSaveWatchlistTv();
    removeWatchlistTv = MockRemoveWatchlistTv();
    container = ProviderContainer.test(
      retry: (retryCount, error) => null,
      overrides: [
        getOnTheAirTvProvider.overrideWithValue(getOnTheAirTv),
        getPopularTvProvider.overrideWithValue(getPopularTv),
        getTopRatedTvProvider.overrideWithValue(getTopRatedTv),
        getWatchlistTvProvider.overrideWithValue(getWatchlistTv),
        searchTvProvider.overrideWithValue(searchTv),
        getTvDetailProvider.overrideWithValue(getTvDetail),
        getTvRecommendationsProvider.overrideWithValue(getTvRecommendations),
        getWatchlistStatusTvProvider.overrideWithValue(getWatchlistStatusTv),
        getTvSeasonEpisodesProvider.overrideWithValue(getTvSeasonEpisodes),
        saveWatchlistTvProvider.overrideWithValue(saveWatchlistTv),
        removeWatchlistTvProvider.overrideWithValue(removeWatchlistTv),
      ],
    );
  });

  // Keeps an auto-dispose provider alive while its future is awaited.
  Future<T> read<T>(ProviderListenable<Future<T>> future) {
    container.listen(future, (previous, next) {});
    return container.read(future);
  }

  final lists = {
    'on the air': (onTheAirTvProvider.future, () => getOnTheAirTv.execute()),
    'popular': (popularTvProvider.future, () => getPopularTv.execute()),
    'top rated': (topRatedTvProvider.future, () => getTopRatedTv.execute()),
    'watchlist': (watchlistTvProvider.future, () => getWatchlistTv.execute()),
  };
  for (final MapEntry(key: name, value: (provider, call)) in lists.entries) {
    group('$name tv', () {
      test('should return tv series from the use case', () async {
        when(call()).thenAnswer((_) async => Right(testTvList));

        expect(await read(provider), testTvList);
      });

      test('should throw the failure when the use case fails', () async {
        when(call()).thenAnswer((_) async => const Left(failure));

        await expectLater(read(provider), throwsA(failure));
      });
    });
  }

  group('tv search result', () {
    test('should return tv series for the query', () async {
      when(searchTv.execute('game of thrones'))
          .thenAnswer((_) async => Right(testTvList));

      expect(
        await read(tvSearchResultProvider('game of thrones').future),
        testTvList,
      );
    });

    test('should throw the failure when search fails', () async {
      when(searchTv.execute('game of thrones'))
          .thenAnswer((_) async => const Left(failure));

      await expectLater(
        read(tvSearchResultProvider('game of thrones').future),
        throwsA(failure),
      );
    });
  });

  group('tv detail', () {
    test('should return the detail of the tv series', () async {
      when(getTvDetail.execute(1399))
          .thenAnswer((_) async => Right(testTvDetail));

      expect(await read(tvDetailProvider(1399).future), testTvDetail);
    });

    test('should throw the failure when getting detail fails', () async {
      when(getTvDetail.execute(1399))
          .thenAnswer((_) async => const Left(failure));

      await expectLater(read(tvDetailProvider(1399).future), throwsA(failure));
    });
  });

  group('tv recommendations', () {
    test('should return recommendations of the tv series', () async {
      when(getTvRecommendations.execute(1399))
          .thenAnswer((_) async => Right(testTvList));

      expect(await read(tvRecommendationsProvider(1399).future), testTvList);
    });

    test(
      'should throw the failure when getting recommendations fails',
      () async {
        when(getTvRecommendations.execute(1399))
            .thenAnswer((_) async => const Left(failure));

        await expectLater(
          read(tvRecommendationsProvider(1399).future),
          throwsA(failure),
        );
      },
    );
  });

  group('tv season episodes', () {
    test('should return episodes of the season', () async {
      when(getTvSeasonEpisodes.execute(1399, 1))
          .thenAnswer((_) async => Right(testEpisodeList));

      expect(
        await read(tvSeasonEpisodesProvider(1399, 1).future),
        testEpisodeList,
      );
    });

    test('should throw the failure when getting episodes fails', () async {
      when(getTvSeasonEpisodes.execute(1399, 1))
          .thenAnswer((_) async => const Left(failure));

      await expectLater(
        read(tvSeasonEpisodesProvider(1399, 1).future),
        throwsA(failure),
      );
    });
  });

  group('tv watchlist status', () {
    final provider = tvWatchlistStatusProvider(testTvDetail.id);

    test('should load the watchlist status', () async {
      when(getWatchlistStatusTv.execute(testTvDetail.id))
          .thenAnswer((_) async => true);

      expect(await read(provider.future), true);
    });

    test(
      'should save the tv series and refresh the status and watchlist',
      () async {
        var isAdded = false;
        when(getWatchlistStatusTv.execute(testTvDetail.id))
            .thenAnswer((_) async => isAdded);
        when(getWatchlistTv.execute())
            .thenAnswer((_) async => const Right(<Tv>[]));
        when(saveWatchlistTv.execute(testTvDetail)).thenAnswer((_) async {
          isAdded = true;
          return const Right('Added to Watchlist');
        });
        await read(provider.future);
        await read(watchlistTvProvider.future);

        final result = await container
            .read(provider.notifier)
            .add(testTvDetail);

        expect(result, const Right<Failure, String>('Added to Watchlist'));
        expect(await read(provider.future), true);
        await read(watchlistTvProvider.future);
        verify(getWatchlistTv.execute()).called(2);
      },
    );

    test('should return the failure when removing fails', () async {
      when(getWatchlistStatusTv.execute(testTvDetail.id))
          .thenAnswer((_) async => true);
      when(removeWatchlistTv.execute(testTvDetail))
          .thenAnswer((_) async => const Left(DatabaseFailure('Failed')));
      await read(provider.future);

      final result = await container
          .read(provider.notifier)
          .remove(testTvDetail);

      expect(result, const Left<Failure, String>(DatabaseFailure('Failed')));
      expect(await read(provider.future), true);
    });
  });
}
