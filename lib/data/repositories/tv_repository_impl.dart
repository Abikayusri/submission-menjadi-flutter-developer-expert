import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ditonton/common/exception.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/data/datasources/tv_local_data_source.dart';
import 'package:ditonton/data/datasources/tv_remote_data_source.dart';
import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/models/tv_table.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/domain/repositories/tv_repository.dart';

class TvRepositoryImpl implements TvRepository {
  final TvRemoteDataSource remoteDataSource;
  final TvLocalDataSource localDataSource;

  TvRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Tv>>> getOnTheAirTv() =>
      _getTvList(remoteDataSource.getOnTheAirTv);

  @override
  Future<Either<Failure, List<Tv>>> getPopularTv() =>
      _getTvList(remoteDataSource.getPopularTv);

  @override
  Future<Either<Failure, List<Tv>>> getTopRatedTv() =>
      _getTvList(remoteDataSource.getTopRatedTv);

  @override
  Future<Either<Failure, List<Tv>>> getTvRecommendations(int id) =>
      _getTvList(() => remoteDataSource.getTvRecommendations(id));

  @override
  Future<Either<Failure, List<Tv>>> searchTv(String query) =>
      _getTvList(() => remoteDataSource.searchTv(query));

  @override
  Future<Either<Failure, TvDetail>> getTvDetail(int id) => _fromRemote(
        () async => (await remoteDataSource.getTvDetail(id)).toEntity(),
  );

  @override
  Future<Either<Failure, List<Episode>>> getTvSeasonEpisodes(
      int id,
      int seasonNumber,
      ) => _fromRemote(() async {
    final result = await remoteDataSource.getTvSeasonEpisodes(id, seasonNumber);
    return result.map((model) => model.toEntity()).toList();
  });

  @override
  Future<Either<Failure, String>> saveWatchList(TvDetail tv) async {
    try {
      final result = await localDataSource.insertWatchlist(
        TvTable.fromEntity(tv),
      );
      return Right(result);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> removeWatchlist(TvDetail tv) async {
    try {
      final result = await localDataSource.removeWatchlist(
        TvTable.fromEntity(tv),
      );
      return Right(result);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    }
  }

  @override
  Future<bool> isAddedToWatchList(int id) async {
    final result = await localDataSource.getTvById(id);
    return result != null;
  }

  @override
  Future<Either<Failure, List<Tv>>> getWatchListTv() async {
    final result = await localDataSource.getWatchlistTv();
    return Right(result.map((data) => data.toEntity()).toList());
  }

  Future<Either<Failure, List<Tv>>> _getTvList(
      Future<List<TvModel>> Function() request,
      ) => _fromRemote(() async {
    final result = await request();
    return result.map((model) => model.toEntity()).toList();
  });

  Future<Either<Failure, T>> _fromRemote<T>(
      Future<T> Function() request,
      ) async {
    try {
      return Right(await request());
    } on ServerException {
      return Left(ServerFailure(''));
    } on SocketException {
      return Left(ConnectionFailure('Failed to connect to the network'));
    }
  }
}