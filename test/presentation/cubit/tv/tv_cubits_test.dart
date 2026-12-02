import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/presentation/cubit/tv/tv_detail_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_recommendations_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_search_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_season_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_watchlist_status_cubit.dart';
import 'package:ditonton/presentation/cubit/watchlist_status_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/test_helper.mocks.dart';

void main() {
  const tId = 1399;
  const tQuery = 'game of thrones';
  const failure = ServerFailure('Server Failure');

  group('TvSearchCubit', () {
    late MockSearchTv searchTv;

    setUp(() => searchTv = MockSearchTv());

    test('initial state should be empty', () {
      expect(TvSearchCubit(searchTv).state, const RequestEmpty<List<Tv>>());
    });

    blocTest<TvSearchCubit, RequestState<List<Tv>>>(
      'should emit [Loading, Loaded] when search succeeds',
      build: () {
        when(searchTv.execute(tQuery))
            .thenAnswer((_) async => Right(testTvList));
        return TvSearchCubit(searchTv);
      },
      act: (cubit) => cubit.search(tQuery),
      expect: () => [
        const RequestLoading<List<Tv>>(),
        RequestLoaded<List<Tv>>(testTvList),
      ],
    );

    blocTest<TvSearchCubit, RequestState<List<Tv>>>(
      'should emit [Loading, Error] when search fails',
      build: () {
        when(searchTv.execute(tQuery))
            .thenAnswer((_) async => const Left(failure));
        return TvSearchCubit(searchTv);
      },
      act: (cubit) => cubit.search(tQuery),
      expect: () => [
        const RequestLoading<List<Tv>>(),
        const RequestError<List<Tv>>('Server Failure'),
      ],
    );
  });

  group('TvDetailCubit', () {
    late MockGetTvDetail getTvDetail;

    setUp(() => getTvDetail = MockGetTvDetail());

    blocTest<TvDetailCubit, RequestState<TvDetail>>(
      'should emit [Loading, Loaded] when detail is gotten',
      build: () {
        when(getTvDetail.execute(tId))
            .thenAnswer((_) async => Right(testTvDetail));
        return TvDetailCubit(getTvDetail);
      },
      act: (cubit) => cubit.fetch(tId),
      expect: () => [
        const RequestLoading<TvDetail>(),
        RequestLoaded<TvDetail>(testTvDetail),
      ],
    );

    blocTest<TvDetailCubit, RequestState<TvDetail>>(
      'should emit [Loading, Error] when getting detail fails',
      build: () {
        when(getTvDetail.execute(tId))
            .thenAnswer((_) async => const Left(failure));
        return TvDetailCubit(getTvDetail);
      },
      act: (cubit) => cubit.fetch(tId),
      expect: () => [
        const RequestLoading<TvDetail>(),
        const RequestError<TvDetail>('Server Failure'),
      ],
    );
  });

  group('TvRecommendationsCubit', () {
    late MockGetTvRecommendations getRecommendations;

    setUp(() => getRecommendations = MockGetTvRecommendations());

    blocTest<TvRecommendationsCubit, RequestState<List<Tv>>>(
      'should emit [Loading, Loaded] when recommendations are gotten',
      build: () {
        when(getRecommendations.execute(tId))
            .thenAnswer((_) async => Right(testTvList));
        return TvRecommendationsCubit(getRecommendations);
      },
      act: (cubit) => cubit.fetch(tId),
      expect: () => [
        const RequestLoading<List<Tv>>(),
        RequestLoaded<List<Tv>>(testTvList),
      ],
    );

    blocTest<TvRecommendationsCubit, RequestState<List<Tv>>>(
      'should emit [Loading, Error] when getting recommendations fails',
      build: () {
        when(getRecommendations.execute(tId))
            .thenAnswer((_) async => const Left(failure));
        return TvRecommendationsCubit(getRecommendations);
      },
      act: (cubit) => cubit.fetch(tId),
      expect: () => [
        const RequestLoading<List<Tv>>(),
        const RequestError<List<Tv>>('Server Failure'),
      ],
    );
  });

  group('TvSeasonCubit', () {
    late MockGetTvSeasonEpisodes getEpisodes;

    setUp(() => getEpisodes = MockGetTvSeasonEpisodes());

    blocTest<TvSeasonCubit, RequestState<List<Episode>>>(
      'should emit [Loading, Loaded] when episodes are gotten',
      build: () {
        when(getEpisodes.execute(tId, 1))
            .thenAnswer((_) async => Right(testEpisodeList));
        return TvSeasonCubit(getEpisodes);
      },
      act: (cubit) => cubit.fetch(tId, 1),
      expect: () => [
        const RequestLoading<List<Episode>>(),
        RequestLoaded<List<Episode>>(testEpisodeList),
      ],
    );

    blocTest<TvSeasonCubit, RequestState<List<Episode>>>(
      'should emit [Loading, Error] when getting episodes fails',
      build: () {
        when(getEpisodes.execute(tId, 1))
            .thenAnswer((_) async => const Left(failure));
        return TvSeasonCubit(getEpisodes);
      },
      act: (cubit) => cubit.fetch(tId, 1),
      expect: () => [
        const RequestLoading<List<Episode>>(),
        const RequestError<List<Episode>>('Server Failure'),
      ],
    );
  });

  group('TvWatchlistStatusCubit', () {
    late MockGetWatchlistStatusTv getStatus;
    late MockSaveWatchlistTv saveWatchlist;
    late MockRemoveWatchlistTv removeWatchlist;

    setUp(() {
      getStatus = MockGetWatchlistStatusTv();
      saveWatchlist = MockSaveWatchlistTv();
      removeWatchlist = MockRemoveWatchlistTv();
    });

    TvWatchlistStatusCubit buildCubit() => TvWatchlistStatusCubit(
      getWatchlistStatusTv: getStatus,
      saveWatchlistTv: saveWatchlist,
      removeWatchlistTv: removeWatchlist,
    );

    test('initial state should not be added', () {
      expect(buildCubit().state, const WatchlistStatusState());
    });

    blocTest<TvWatchlistStatusCubit, WatchlistStatusState>(
      'should load watchlist status',
      build: () {
        when(getStatus.execute(tId)).thenAnswer((_) async => true);
        return buildCubit();
      },
      act: (cubit) => cubit.load(tId),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(isAdded: true),
      ],
    );

    blocTest<TvWatchlistStatusCubit, WatchlistStatusState>(
      'should emit success message when tv is added',
      build: () {
        when(saveWatchlist.execute(testTvDetail))
            .thenAnswer((_) async => const Right('Added to Watchlist'));
        when(getStatus.execute(testTvDetail.id)).thenAnswer((_) async => true);
        return buildCubit();
      },
      act: (cubit) => cubit.add(testTvDetail),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(
          isAdded: true,
          message: 'Added to Watchlist',
        ),
      ],
    );

    blocTest<TvWatchlistStatusCubit, WatchlistStatusState>(
      'should emit failure message when adding fails',
      build: () {
        when(saveWatchlist.execute(testTvDetail))
            .thenAnswer((_) async => const Left(DatabaseFailure('Failed')));
        when(getStatus.execute(testTvDetail.id)).thenAnswer((_) async => false);
        return buildCubit();
      },
      act: (cubit) => cubit.add(testTvDetail),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(
          isAdded: false,
          message: 'Failed',
          isFailure: true,
        ),
      ],
    );

    blocTest<TvWatchlistStatusCubit, WatchlistStatusState>(
      'should clear the previous message before removing',
      build: () {
        when(removeWatchlist.execute(testTvDetail))
            .thenAnswer((_) async => const Right('Removed from Watchlist'));
        when(getStatus.execute(testTvDetail.id)).thenAnswer((_) async => false);
        return buildCubit();
      },
      seed: () => const WatchlistStatusState(
        isAdded: true,
        message: 'Added to Watchlist',
      ),
      act: (cubit) => cubit.remove(testTvDetail),
      expect: () => [
        const WatchlistStatusState(isAdded: true),
        const WatchlistStatusState(
          isAdded: false,
          message: 'Removed from Watchlist',
        ),
      ],
    );
  });
}
