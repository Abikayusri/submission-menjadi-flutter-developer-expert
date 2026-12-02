import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/presentation/bloc/tv/tv_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_search_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_season_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_watchlist_status_bloc.dart';
import 'package:ditonton/presentation/bloc/watchlist_status_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/test_helper.mocks.dart';

void main() {
  const tId = 1399;
  const tQuery = 'game of thrones';
  const failure = ServerFailure('Server Failure');

  group('TvSearchBloc', () {
    late MockSearchTv searchTv;

    setUp(() => searchTv = MockSearchTv());

    test('initial state should be empty', () {
      expect(TvSearchBloc(searchTv).state, const RequestEmpty<List<Tv>>());
    });

    blocTest<TvSearchBloc, RequestState<List<Tv>>>(
      'should emit [Loading, Loaded] when search succeeds',
      build: () {
        when(searchTv.execute(tQuery))
            .thenAnswer((_) async => Right(testTvList));
        return TvSearchBloc(searchTv);
      },
      act: (bloc) => bloc.add(const TvSearchSubmitted(tQuery)),
      expect: () => [
        const RequestLoading<List<Tv>>(),
        RequestLoaded<List<Tv>>(testTvList),
      ],
    );

    blocTest<TvSearchBloc, RequestState<List<Tv>>>(
      'should emit [Loading, Error] when search fails',
      build: () {
        when(searchTv.execute(tQuery))
            .thenAnswer((_) async => const Left(failure));
        return TvSearchBloc(searchTv);
      },
      act: (bloc) => bloc.add(const TvSearchSubmitted(tQuery)),
      expect: () => [
        const RequestLoading<List<Tv>>(),
        const RequestError<List<Tv>>('Server Failure'),
      ],
    );
  });

  group('TvDetailBloc', () {
    late MockGetTvDetail getTvDetail;

    setUp(() => getTvDetail = MockGetTvDetail());

    blocTest<TvDetailBloc, RequestState<TvDetail>>(
      'should emit [Loading, Loaded] when detail is gotten',
      build: () {
        when(getTvDetail.execute(tId))
            .thenAnswer((_) async => Right(testTvDetail));
        return TvDetailBloc(getTvDetail);
      },
      act: (bloc) => bloc.add(const FetchTvDetail(tId)),
      expect: () => [
        const RequestLoading<TvDetail>(),
        RequestLoaded<TvDetail>(testTvDetail),
      ],
    );

    blocTest<TvDetailBloc, RequestState<TvDetail>>(
      'should emit [Loading, Error] when getting detail fails',
      build: () {
        when(getTvDetail.execute(tId))
            .thenAnswer((_) async => const Left(failure));
        return TvDetailBloc(getTvDetail);
      },
      act: (bloc) => bloc.add(const FetchTvDetail(tId)),
      expect: () => [
        const RequestLoading<TvDetail>(),
        const RequestError<TvDetail>('Server Failure'),
      ],
    );
  });

  group('TvRecommendationsBloc', () {
    late MockGetTvRecommendations getRecommendations;

    setUp(() => getRecommendations = MockGetTvRecommendations());

    blocTest<TvRecommendationsBloc, RequestState<List<Tv>>>(
      'should emit [Loading, Loaded] when recommendations are gotten',
      build: () {
        when(getRecommendations.execute(tId))
            .thenAnswer((_) async => Right(testTvList));
        return TvRecommendationsBloc(getRecommendations);
      },
      act: (bloc) => bloc.add(const FetchTvRecommendations(tId)),
      expect: () => [
        const RequestLoading<List<Tv>>(),
        RequestLoaded<List<Tv>>(testTvList),
      ],
    );

    blocTest<TvRecommendationsBloc, RequestState<List<Tv>>>(
      'should emit [Loading, Error] when getting recommendations fails',
      build: () {
        when(getRecommendations.execute(tId))
            .thenAnswer((_) async => const Left(failure));
        return TvRecommendationsBloc(getRecommendations);
      },
      act: (bloc) => bloc.add(const FetchTvRecommendations(tId)),
      expect: () => [
        const RequestLoading<List<Tv>>(),
        const RequestError<List<Tv>>('Server Failure'),
      ],
    );
  });

  group('TvSeasonBloc', () {
    late MockGetTvSeasonEpisodes getEpisodes;
    const event = FetchTvSeasonEpisodes(tvId: tId, seasonNumber: 1);

    setUp(() => getEpisodes = MockGetTvSeasonEpisodes());

    blocTest<TvSeasonBloc, RequestState<List<Episode>>>(
      'should emit [Loading, Loaded] when episodes are gotten',
      build: () {
        when(getEpisodes.execute(tId, 1))
            .thenAnswer((_) async => Right(testEpisodeList));
        return TvSeasonBloc(getEpisodes);
      },
      act: (bloc) => bloc.add(event),
      expect: () => [
        const RequestLoading<List<Episode>>(),
        RequestLoaded<List<Episode>>(testEpisodeList),
      ],
    );

    blocTest<TvSeasonBloc, RequestState<List<Episode>>>(
      'should emit [Loading, Error] when getting episodes fails',
      build: () {
        when(getEpisodes.execute(tId, 1))
            .thenAnswer((_) async => const Left(failure));
        return TvSeasonBloc(getEpisodes);
      },
      act: (bloc) => bloc.add(event),
      expect: () => [
        const RequestLoading<List<Episode>>(),
        const RequestError<List<Episode>>('Server Failure'),
      ],
    );
  });

  group('TvWatchlistStatusBloc', () {
    late MockGetWatchlistStatusTv getStatus;
    late MockSaveWatchlistTv saveWatchlist;
    late MockRemoveWatchlistTv removeWatchlist;

    setUp(() {
      getStatus = MockGetWatchlistStatusTv();
      saveWatchlist = MockSaveWatchlistTv();
      removeWatchlist = MockRemoveWatchlistTv();
    });

    TvWatchlistStatusBloc buildBloc() => TvWatchlistStatusBloc(
      getWatchlistStatusTv: getStatus,
      saveWatchlistTv: saveWatchlist,
      removeWatchlistTv: removeWatchlist,
    );

    test('initial state should not be added', () {
      expect(buildBloc().state, const WatchlistStatusState());
    });

    blocTest<TvWatchlistStatusBloc, WatchlistStatusState>(
      'should load watchlist status',
      build: () {
        when(getStatus.execute(tId)).thenAnswer((_) async => true);
        return buildBloc();
      },
      act: (bloc) => bloc.add(const LoadTvWatchlistStatus(tId)),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(isAdded: true),
      ],
    );

    blocTest<TvWatchlistStatusBloc, WatchlistStatusState>(
      'should emit success message when tv is added',
      build: () {
        when(saveWatchlist.execute(testTvDetail))
            .thenAnswer((_) async => const Right('Added to Watchlist'));
        when(getStatus.execute(testTvDetail.id)).thenAnswer((_) async => true);
        return buildBloc();
      },
      act: (bloc) => bloc.add(AddTvToWatchlist(testTvDetail)),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(
          isAdded: true,
          message: 'Added to Watchlist',
        ),
      ],
    );

    blocTest<TvWatchlistStatusBloc, WatchlistStatusState>(
      'should emit failure message when adding fails',
      build: () {
        when(saveWatchlist.execute(testTvDetail))
            .thenAnswer((_) async => const Left(DatabaseFailure('Failed')));
        when(getStatus.execute(testTvDetail.id)).thenAnswer((_) async => false);
        return buildBloc();
      },
      act: (bloc) => bloc.add(AddTvToWatchlist(testTvDetail)),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(
          isAdded: false,
          message: 'Failed',
          isFailure: true,
        ),
      ],
    );

    blocTest<TvWatchlistStatusBloc, WatchlistStatusState>(
      'should clear the previous message before removing',
      build: () {
        when(removeWatchlist.execute(testTvDetail))
            .thenAnswer((_) async => const Right('Removed from Watchlist'));
        when(getStatus.execute(testTvDetail.id)).thenAnswer((_) async => false);
        return buildBloc();
      },
      seed: () => const WatchlistStatusState(
        isAdded: true,
        message: 'Added to Watchlist',
      ),
      act: (bloc) => bloc.add(RemoveTvFromWatchlist(testTvDetail)),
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
