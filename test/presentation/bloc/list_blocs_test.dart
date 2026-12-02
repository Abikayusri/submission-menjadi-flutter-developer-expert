import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_list_blocs.dart';
import 'package:ditonton/presentation/bloc/tv/tv_list_blocs.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../dummy_data/dummy_tv_objects.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  void testListBloc<T>({
    required String description,
    required ListBloc<T> Function() build,
    required void Function(Either<Failure, List<T>> result) arrange,
    required List<T> data,
  }) {
    group(description, () {
      test('initial state should be empty', () {
        expect(build().state, RequestEmpty<List<T>>());
      });

      blocTest<ListBloc<T>, RequestState<List<T>>>(
        'should emit [Loading, Loaded] when data is gotten successfully',
        build: () {
          arrange(Right(data));
          return build();
        },
        act: (bloc) => bloc.add(const FetchList()),
        expect: () => [RequestLoading<List<T>>(), RequestLoaded<List<T>>(data)],
      );

      blocTest<ListBloc<T>, RequestState<List<T>>>(
        'should emit [Loading, Error] when getting data fails',
        build: () {
          arrange(const Left(ServerFailure('Server Failure')));
          return build();
        },
        act: (bloc) => bloc.add(const FetchList()),
        expect: () => [
          RequestLoading<List<T>>(),
          RequestError<List<T>>('Server Failure'),
        ],
      );
    });
  }

  final getNowPlayingMovies = MockGetNowPlayingMovies();
  final getPopularMovies = MockGetPopularMovies();
  final getTopRatedMovies = MockGetTopRatedMovies();
  final getWatchlistMovies = MockGetWatchlistMovies();
  final getOnTheAirTv = MockGetOnTheAirTv();
  final getPopularTv = MockGetPopularTv();
  final getTopRatedTv = MockGetTopRatedTv();
  final getWatchlistTv = MockGetWatchlistTv();

  testListBloc(
    description: 'NowPlayingMoviesBloc',
    build: () => NowPlayingMoviesBloc(getNowPlayingMovies),
    arrange: (result) =>
        when(getNowPlayingMovies.execute()).thenAnswer((_) async => result),
    data: testMovieList,
  );
  testListBloc(
    description: 'PopularMoviesBloc',
    build: () => PopularMoviesBloc(getPopularMovies),
    arrange: (result) =>
        when(getPopularMovies.execute()).thenAnswer((_) async => result),
    data: testMovieList,
  );
  testListBloc(
    description: 'TopRatedMoviesBloc',
    build: () => TopRatedMoviesBloc(getTopRatedMovies),
    arrange: (result) =>
        when(getTopRatedMovies.execute()).thenAnswer((_) async => result),
    data: testMovieList,
  );
  testListBloc(
    description: 'WatchlistMoviesBloc',
    build: () => WatchlistMoviesBloc(getWatchlistMovies),
    arrange: (result) =>
        when(getWatchlistMovies.execute()).thenAnswer((_) async => result),
    data: [testWatchlistMovie],
  );
  testListBloc(
    description: 'OnTheAirTvBloc',
    build: () => OnTheAirTvBloc(getOnTheAirTv),
    arrange: (result) =>
        when(getOnTheAirTv.execute()).thenAnswer((_) async => result),
    data: testTvList,
  );
  testListBloc(
    description: 'PopularTvBloc',
    build: () => PopularTvBloc(getPopularTv),
    arrange: (result) =>
        when(getPopularTv.execute()).thenAnswer((_) async => result),
    data: testTvList,
  );
  testListBloc(
    description: 'TopRatedTvBloc',
    build: () => TopRatedTvBloc(getTopRatedTv),
    arrange: (result) =>
        when(getTopRatedTv.execute()).thenAnswer((_) async => result),
    data: testTvList,
  );
  testListBloc(
    description: 'WatchlistTvBloc',
    build: () => WatchlistTvBloc(getWatchlistTv),
    arrange: (result) =>
        when(getWatchlistTv.execute()).thenAnswer((_) async => result),
    data: [testWatchlistTv],
  );
}
