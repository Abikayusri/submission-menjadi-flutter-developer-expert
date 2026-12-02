import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/presentation/cubit/movie/movie_detail_cubit.dart';
import 'package:ditonton/presentation/cubit/movie/movie_recommendations_cubit.dart';
import 'package:ditonton/presentation/cubit/movie/movie_search_cubit.dart';
import 'package:ditonton/presentation/cubit/movie/movie_watchlist_status_cubit.dart';
import 'package:ditonton/presentation/cubit/watchlist_status_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import '../../../helpers/test_helper.mocks.dart';

void main() {
  const tId = 1;
  const tQuery = 'spiderman';
  const failure = ServerFailure('Server Failure');

  group('MovieSearchCubit', () {
    late MockSearchMovies searchMovies;

    setUp(() => searchMovies = MockSearchMovies());

    test('initial state should be empty', () {
      expect(
        MovieSearchCubit(searchMovies).state,
        const RequestEmpty<List<Movie>>(),
      );
    });

    blocTest<MovieSearchCubit, RequestState<List<Movie>>>(
      'should emit [Loading, Loaded] when search succeeds',
      build: () {
        when(searchMovies.execute(tQuery))
            .thenAnswer((_) async => Right(testMovieList));
        return MovieSearchCubit(searchMovies);
      },
      act: (cubit) => cubit.search(tQuery),
      expect: () => [
        const RequestLoading<List<Movie>>(),
        RequestLoaded<List<Movie>>(testMovieList),
      ],
      verify: (_) => verify(searchMovies.execute(tQuery)),
    );

    blocTest<MovieSearchCubit, RequestState<List<Movie>>>(
      'should emit [Loading, Error] when search fails',
      build: () {
        when(searchMovies.execute(tQuery))
            .thenAnswer((_) async => const Left(failure));
        return MovieSearchCubit(searchMovies);
      },
      act: (cubit) => cubit.search(tQuery),
      expect: () => [
        const RequestLoading<List<Movie>>(),
        const RequestError<List<Movie>>('Server Failure'),
      ],
    );
  });

  group('MovieDetailCubit', () {
    late MockGetMovieDetail getMovieDetail;

    setUp(() => getMovieDetail = MockGetMovieDetail());

    blocTest<MovieDetailCubit, RequestState<MovieDetail>>(
      'should emit [Loading, Loaded] when detail is gotten',
      build: () {
        when(getMovieDetail.execute(tId))
            .thenAnswer((_) async => Right(testMovieDetail));
        return MovieDetailCubit(getMovieDetail);
      },
      act: (cubit) => cubit.fetch(tId),
      expect: () => [
        const RequestLoading<MovieDetail>(),
        RequestLoaded<MovieDetail>(testMovieDetail),
      ],
    );

    blocTest<MovieDetailCubit, RequestState<MovieDetail>>(
      'should emit [Loading, Error] when getting detail fails',
      build: () {
        when(getMovieDetail.execute(tId))
            .thenAnswer((_) async => const Left(failure));
        return MovieDetailCubit(getMovieDetail);
      },
      act: (cubit) => cubit.fetch(tId),
      expect: () => [
        const RequestLoading<MovieDetail>(),
        const RequestError<MovieDetail>('Server Failure'),
      ],
    );
  });

  group('MovieRecommendationsCubit', () {
    late MockGetMovieRecommendations getRecommendations;

    setUp(() => getRecommendations = MockGetMovieRecommendations());

    blocTest<MovieRecommendationsCubit, RequestState<List<Movie>>>(
      'should emit [Loading, Loaded] when recommendations are gotten',
      build: () {
        when(getRecommendations.execute(tId))
            .thenAnswer((_) async => Right(testMovieList));
        return MovieRecommendationsCubit(getRecommendations);
      },
      act: (cubit) => cubit.fetch(tId),
      expect: () => [
        const RequestLoading<List<Movie>>(),
        RequestLoaded<List<Movie>>(testMovieList),
      ],
    );

    blocTest<MovieRecommendationsCubit, RequestState<List<Movie>>>(
      'should emit [Loading, Error] when getting recommendations fails',
      build: () {
        when(getRecommendations.execute(tId))
            .thenAnswer((_) async => const Left(failure));
        return MovieRecommendationsCubit(getRecommendations);
      },
      act: (cubit) => cubit.fetch(tId),
      expect: () => [
        const RequestLoading<List<Movie>>(),
        const RequestError<List<Movie>>('Server Failure'),
      ],
    );
  });

  group('MovieWatchlistStatusCubit', () {
    late MockGetWatchListStatus getWatchListStatus;
    late MockSaveWatchlist saveWatchlist;
    late MockRemoveWatchlist removeWatchlist;

    setUp(() {
      getWatchListStatus = MockGetWatchListStatus();
      saveWatchlist = MockSaveWatchlist();
      removeWatchlist = MockRemoveWatchlist();
    });

    MovieWatchlistStatusCubit buildCubit() => MovieWatchlistStatusCubit(
      getWatchListStatus: getWatchListStatus,
      saveWatchlist: saveWatchlist,
      removeWatchlist: removeWatchlist,
    );

    test('initial state should not be added', () {
      expect(buildCubit().state, const WatchlistStatusState());
    });

    blocTest<MovieWatchlistStatusCubit, WatchlistStatusState>(
      'should load watchlist status',
      build: () {
        when(getWatchListStatus.execute(tId)).thenAnswer((_) async => true);
        return buildCubit();
      },
      act: (cubit) => cubit.load(tId),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(isAdded: true),
      ],
    );

    blocTest<MovieWatchlistStatusCubit, WatchlistStatusState>(
      'should emit success message when movie is added',
      build: () {
        when(saveWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => const Right('Added to Watchlist'));
        when(getWatchListStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => true);
        return buildCubit();
      },
      act: (cubit) => cubit.add(testMovieDetail),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(
          isAdded: true,
          message: 'Added to Watchlist',
        ),
      ],
      verify: (_) => verify(saveWatchlist.execute(testMovieDetail)),
    );

    blocTest<MovieWatchlistStatusCubit, WatchlistStatusState>(
      'should emit failure message when adding fails',
      build: () {
        when(saveWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => const Left(DatabaseFailure('Failed')));
        when(getWatchListStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => false);
        return buildCubit();
      },
      act: (cubit) => cubit.add(testMovieDetail),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(
          isAdded: false,
          message: 'Failed',
          isFailure: true,
        ),
      ],
    );

    blocTest<MovieWatchlistStatusCubit, WatchlistStatusState>(
      'should clear the previous message before removing',
      build: () {
        when(removeWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => const Right('Removed from Watchlist'));
        when(getWatchListStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => false);
        return buildCubit();
      },
      seed: () => const WatchlistStatusState(
        isAdded: true,
        message: 'Added to Watchlist',
      ),
      act: (cubit) => cubit.remove(testMovieDetail),
      expect: () => [
        const WatchlistStatusState(isAdded: true),
        const WatchlistStatusState(
          isAdded: false,
          message: 'Removed from Watchlist',
        ),
      ],
      verify: (_) => verify(removeWatchlist.execute(testMovieDetail)),
    );
  });
}
