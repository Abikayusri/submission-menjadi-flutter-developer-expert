import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/presentation/cubit/list_cubit.dart';
import 'package:ditonton/presentation/cubit/movie/movie_list_cubits.dart';
import 'package:ditonton/presentation/cubit/tv/tv_list_cubits.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../dummy_data/dummy_tv_objects.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  void testListCubit<T>({
    required String description,
    required ListCubit<T> Function() build,
    required void Function(Either<Failure, List<T>> result) arrange,
    required List<T> data,
  }) {
    group(description, () {
      test('initial state should be empty', () {
        expect(build().state, RequestEmpty<List<T>>());
      });

      blocTest<ListCubit<T>, RequestState<List<T>>>(
        'should emit [Loading, Loaded] when data is gotten successfully',
        build: () {
          arrange(Right(data));
          return build();
        },
        act: (cubit) => cubit.fetch(),
        expect: () => [RequestLoading<List<T>>(), RequestLoaded<List<T>>(data)],
      );

      blocTest<ListCubit<T>, RequestState<List<T>>>(
        'should emit [Loading, Error] when getting data fails',
        build: () {
          arrange(const Left(ServerFailure('Server Failure')));
          return build();
        },
        act: (cubit) => cubit.fetch(),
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

  testListCubit(
    description: 'NowPlayingMoviesCubit',
    build: () => NowPlayingMoviesCubit(getNowPlayingMovies),
    arrange: (result) =>
        when(getNowPlayingMovies.execute()).thenAnswer((_) async => result),
    data: testMovieList,
  );
  testListCubit(
    description: 'PopularMoviesCubit',
    build: () => PopularMoviesCubit(getPopularMovies),
    arrange: (result) =>
        when(getPopularMovies.execute()).thenAnswer((_) async => result),
    data: testMovieList,
  );
  testListCubit(
    description: 'TopRatedMoviesCubit',
    build: () => TopRatedMoviesCubit(getTopRatedMovies),
    arrange: (result) =>
        when(getTopRatedMovies.execute()).thenAnswer((_) async => result),
    data: testMovieList,
  );
  testListCubit(
    description: 'WatchlistMoviesCubit',
    build: () => WatchlistMoviesCubit(getWatchlistMovies),
    arrange: (result) =>
        when(getWatchlistMovies.execute()).thenAnswer((_) async => result),
    data: [testWatchlistMovie],
  );
  testListCubit(
    description: 'OnTheAirTvCubit',
    build: () => OnTheAirTvCubit(getOnTheAirTv),
    arrange: (result) =>
        when(getOnTheAirTv.execute()).thenAnswer((_) async => result),
    data: testTvList,
  );
  testListCubit(
    description: 'PopularTvCubit',
    build: () => PopularTvCubit(getPopularTv),
    arrange: (result) =>
        when(getPopularTv.execute()).thenAnswer((_) async => result),
    data: testTvList,
  );
  testListCubit(
    description: 'TopRatedTvCubit',
    build: () => TopRatedTvCubit(getTopRatedTv),
    arrange: (result) =>
        when(getTopRatedTv.execute()).thenAnswer((_) async => result),
    data: testTvList,
  );
  testListCubit(
    description: 'WatchlistTvCubit',
    build: () => WatchlistTvCubit(getWatchlistTv),
    arrange: (result) =>
        when(getWatchlistTv.execute()).thenAnswer((_) async => result),
    data: [testWatchlistTv],
  );
}
