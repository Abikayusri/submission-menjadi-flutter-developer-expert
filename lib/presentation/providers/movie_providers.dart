import 'package:dartz/dartz.dart' show Either;
import 'package:ditonton/common/either_extension.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/injection.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'movie_providers.g.dart';

@riverpod
Future<List<Movie>> nowPlayingMovies(Ref ref) =>
    ref.watch(getNowPlayingMoviesProvider).execute().orThrow();

@riverpod
Future<List<Movie>> popularMovies(Ref ref) =>
    ref.watch(getPopularMoviesProvider).execute().orThrow();

@riverpod
Future<List<Movie>> topRatedMovies(Ref ref) =>
    ref.watch(getTopRatedMoviesProvider).execute().orThrow();

@riverpod
Future<List<Movie>> watchlistMovies(Ref ref) =>
    ref.watch(getWatchlistMoviesProvider).execute().orThrow();

@riverpod
Future<List<Movie>> movieSearchResult(Ref ref, String query) =>
    ref.watch(searchMoviesProvider).execute(query).orThrow();

@riverpod
Future<MovieDetail> movieDetail(Ref ref, int id) =>
    ref.watch(getMovieDetailProvider).execute(id).orThrow();

@riverpod
Future<List<Movie>> movieRecommendations(Ref ref, int id) =>
    ref.watch(getMovieRecommendationsProvider).execute(id).orThrow();

@riverpod
class MovieWatchlistStatus extends _$MovieWatchlistStatus {
  @override
  Future<bool> build(int id) =>
      ref.watch(getWatchListStatusProvider).execute(id);

  Future<Either<Failure, String>> add(MovieDetail movie) =>
      _update(ref.read(saveWatchlistProvider).execute(movie));

  Future<Either<Failure, String>> remove(MovieDetail movie) =>
      _update(ref.read(removeWatchlistProvider).execute(movie));

  Future<Either<Failure, String>> _update(
    Future<Either<Failure, String>> request,
  ) async {
    final result = await request;
    state = AsyncData(await ref.read(getWatchListStatusProvider).execute(id));
    ref.invalidate(watchlistMoviesProvider);
    return result;
  }
}
