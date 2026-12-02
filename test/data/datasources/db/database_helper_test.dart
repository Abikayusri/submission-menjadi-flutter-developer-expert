import 'dart:io';

import 'package:ditonton/data/datasources/db/database_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../dummy_data/dummy_objects.dart';
import '../../../dummy_data/dummy_tv_objects.dart';

void main() {
  late Directory tempDir;
  final databaseHelper = DatabaseHelper();

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
    tempDir = await Directory.systemTemp.createTemp('ditonton_db_test');
    await databaseFactory.setDatabasesPath(tempDir.path);
  });

  tearDownAll(() async {
    (await databaseHelper.database)!.close();
    await tempDir.delete(recursive: true);
  });

  group('movie watchlist', () {
    test('should insert, read and remove a movie', () async {
      await databaseHelper.insertWatchlist(testMovieTable);

      expect(
        await databaseHelper.getMovieById(testMovieTable.id),
        testMovieTable.toJson(),
      );
      expect(await databaseHelper.getWatchlistMovies(), [
        testMovieTable.toJson(),
      ]);

      await databaseHelper.removeWatchlist(testMovieTable);

      expect(await databaseHelper.getMovieById(testMovieTable.id), isNull);
    });
  });

  group('tv watchlist', () {
    test('should insert, read and remove a tv series', () async {
      await databaseHelper.insertWatchlistTv(testTvTable);

      expect(
        await databaseHelper.getTvById(testTvTable.id),
        testTvTable.toJson(),
      );
      expect(await databaseHelper.getWatchlistTv(), [testTvTable.toJson()]);

      await databaseHelper.removeWatchlistTv(testTvTable);

      expect(await databaseHelper.getTvById(testTvTable.id), isNull);
    });
  });
}
