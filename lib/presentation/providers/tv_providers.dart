import 'package:dartz/dartz.dart' show Either;
import 'package:ditonton/common/either_extension.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/injection.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tv_providers.g.dart';

@riverpod
Future<List<Tv>> onTheAirTv(Ref ref) =>
    ref.watch(getOnTheAirTvProvider).execute().orThrow();

@riverpod
Future<List<Tv>> popularTv(Ref ref) =>
    ref.watch(getPopularTvProvider).execute().orThrow();

@riverpod
Future<List<Tv>> topRatedTv(Ref ref) =>
    ref.watch(getTopRatedTvProvider).execute().orThrow();

@riverpod
Future<List<Tv>> watchlistTv(Ref ref) =>
    ref.watch(getWatchlistTvProvider).execute().orThrow();

@riverpod
Future<List<Tv>> tvSearchResult(Ref ref, String query) =>
    ref.watch(searchTvProvider).execute(query).orThrow();

@riverpod
Future<TvDetail> tvDetail(Ref ref, int id) =>
    ref.watch(getTvDetailProvider).execute(id).orThrow();

@riverpod
Future<List<Tv>> tvRecommendations(Ref ref, int id) =>
    ref.watch(getTvRecommendationsProvider).execute(id).orThrow();

@riverpod
Future<List<Episode>> tvSeasonEpisodes(Ref ref, int tvId, int seasonNumber) =>
    ref
        .watch(getTvSeasonEpisodesProvider)
        .execute(tvId, seasonNumber)
        .orThrow();

@riverpod
class TvWatchlistStatus extends _$TvWatchlistStatus {
  @override
  Future<bool> build(int id) =>
      ref.watch(getWatchlistStatusTvProvider).execute(id);

  Future<Either<Failure, String>> add(TvDetail tv) =>
      _update(ref.read(saveWatchlistTvProvider).execute(tv));

  Future<Either<Failure, String>> remove(TvDetail tv) =>
      _update(ref.read(removeWatchlistTvProvider).execute(tv));

  Future<Either<Failure, String>> _update(
    Future<Either<Failure, String>> request,
  ) async {
    final result = await request;
    state = AsyncData(await ref.read(getWatchlistStatusTvProvider).execute(id));
    ref.invalidate(watchlistTvProvider);
    return result;
  }
}
