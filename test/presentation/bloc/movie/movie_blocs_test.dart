import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/presentation/bloc/movie/movie_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_search_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_watchlist_status_bloc.dart';
import 'package:ditonton/presentation/bloc/watchlist_status_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import '../../../helpers/test_helper.mocks.dart';

void main() {
  const tId = 1;
  const tQuery = 'spiderman';
  const failure = ServerFailure('Server Failure');

  group('MovieSearchBloc', () {
    late MockSearchMovies searchMovies;

    setUp(() => searchMovies = MockSearchMovies());

    test('initial state should be empty', () {
      expect(
        MovieSearchBloc(searchMovies).state,
        const RequestEmpty<List<Movie>>(),
      );
    });

    blocTest<MovieSearchBloc, RequestState<List<Movie>>>(
      'should emit [Loading, Loaded] when search succeeds',
      build: () {
        when(searchMovies.execute(tQuery))
            .thenAnswer((_) async => Right(testMovieList));
        return MovieSearchBloc(searchMovies);
      },
      act: (bloc) => bloc.add(const MovieSearchSubmitted(tQuery)),
      expect: () => [
        const RequestLoading<List<Movie>>(),
        RequestLoaded<List<Movie>>(testMovieList),
      ],
      verify: (_) => verify(searchMovies.execute(tQuery)),
    );

    blocTest<MovieSearchBloc, RequestState<List<Movie>>>(
      'should emit [Loading, Error] when search fails',
      build: () {
        when(searchMovies.execute(tQuery))
            .thenAnswer((_) async => const Left(failure));
        return MovieSearchBloc(searchMovies);
      },
      act: (bloc) => bloc.add(const MovieSearchSubmitted(tQuery)),
      expect: () => [
        const RequestLoading<List<Movie>>(),
        const RequestError<List<Movie>>('Server Failure'),
      ],
    );
  });

  group('MovieDetailBloc', () {
    late MockGetMovieDetail getMovieDetail;

    setUp(() => getMovieDetail = MockGetMovieDetail());

    blocTest<MovieDetailBloc, RequestState<MovieDetail>>(
      'should emit [Loading, Loaded] when detail is gotten',
      build: () {
        when(getMovieDetail.execute(tId))
            .thenAnswer((_) async => Right(testMovieDetail));
        return MovieDetailBloc(getMovieDetail);
      },
      act: (bloc) => bloc.add(const FetchMovieDetail(tId)),
      expect: () => [
        const RequestLoading<MovieDetail>(),
        RequestLoaded<MovieDetail>(testMovieDetail),
      ],
    );

    blocTest<MovieDetailBloc, RequestState<MovieDetail>>(
      'should emit [Loading, Error] when getting detail fails',
      build: () {
        when(getMovieDetail.execute(tId))
            .thenAnswer((_) async => const Left(failure));
        return MovieDetailBloc(getMovieDetail);
      },
      act: (bloc) => bloc.add(const FetchMovieDetail(tId)),
      expect: () => [
        const RequestLoading<MovieDetail>(),
        const RequestError<MovieDetail>('Server Failure'),
      ],
    );
  });

  group('MovieRecommendationsBloc', () {
    late MockGetMovieRecommendations getRecommendations;

    setUp(() => getRecommendations = MockGetMovieRecommendations());

    blocTest<MovieRecommendationsBloc, RequestState<List<Movie>>>(
      'should emit [Loading, Loaded] when recommendations are gotten',
      build: () {
        when(getRecommendations.execute(tId))
            .thenAnswer((_) async => Right(testMovieList));
        return MovieRecommendationsBloc(getRecommendations);
      },
      act: (bloc) => bloc.add(const FetchMovieRecommendations(tId)),
      expect: () => [
        const RequestLoading<List<Movie>>(),
        RequestLoaded<List<Movie>>(testMovieList),
      ],
    );

    blocTest<MovieRecommendationsBloc, RequestState<List<Movie>>>(
      'should emit [Loading, Error] when getting recommendations fails',
      build: () {
        when(getRecommendations.execute(tId))
            .thenAnswer((_) async => const Left(failure));
        return MovieRecommendationsBloc(getRecommendations);
      },
      act: (bloc) => bloc.add(const FetchMovieRecommendations(tId)),
      expect: () => [
        const RequestLoading<List<Movie>>(),
        const RequestError<List<Movie>>('Server Failure'),
      ],
    );
  });

  group('MovieWatchlistStatusBloc', () {
    late MockGetWatchListStatus getWatchListStatus;
    late MockSaveWatchlist saveWatchlist;
    late MockRemoveWatchlist removeWatchlist;

    setUp(() {
      getWatchListStatus = MockGetWatchListStatus();
      saveWatchlist = MockSaveWatchlist();
      removeWatchlist = MockRemoveWatchlist();
    });

    MovieWatchlistStatusBloc buildBloc() => MovieWatchlistStatusBloc(
      getWatchListStatus: getWatchListStatus,
      saveWatchlist: saveWatchlist,
      removeWatchlist: removeWatchlist,
    );

    test('initial state should not be added', () {
      expect(buildBloc().state, const WatchlistStatusState());
    });

    blocTest<MovieWatchlistStatusBloc, WatchlistStatusState>(
      'should load watchlist status',
      build: () {
        when(getWatchListStatus.execute(tId)).thenAnswer((_) async => true);
        return buildBloc();
      },
      act: (bloc) => bloc.add(const LoadMovieWatchlistStatus(tId)),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(isAdded: true),
      ],
    );

    blocTest<MovieWatchlistStatusBloc, WatchlistStatusState>(
      'should emit success message when movie is added',
      build: () {
        when(saveWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => const Right('Added to Watchlist'));
        when(getWatchListStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => true);
        return buildBloc();
      },
      act: (bloc) => bloc.add(AddMovieToWatchlist(testMovieDetail)),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(
          isAdded: true,
          message: 'Added to Watchlist',
        ),
      ],
      verify: (_) => verify(saveWatchlist.execute(testMovieDetail)),
    );

    blocTest<MovieWatchlistStatusBloc, WatchlistStatusState>(
      'should emit failure message when adding fails',
      build: () {
        when(saveWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => const Left(DatabaseFailure('Failed')));
        when(getWatchListStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => false);
        return buildBloc();
      },
      act: (bloc) => bloc.add(AddMovieToWatchlist(testMovieDetail)),
      expect: () => [
        const WatchlistStatusState(),
        const WatchlistStatusState(
          isAdded: false,
          message: 'Failed',
          isFailure: true,
        ),
      ],
    );

    blocTest<MovieWatchlistStatusBloc, WatchlistStatusState>(
      'should clear the previous message before removing',
      build: () {
        when(removeWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => const Right('Removed from Watchlist'));
        when(getWatchListStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => false);
        return buildBloc();
      },
      seed: () => const WatchlistStatusState(
        isAdded: true,
        message: 'Added to Watchlist',
      ),
      act: (bloc) => bloc.add(RemoveMovieFromWatchlist(testMovieDetail)),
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
