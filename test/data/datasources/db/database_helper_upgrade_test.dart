import 'dart:io';

import 'package:ditonton/data/datasources/db/database_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../dummy_data/dummy_tv_objects.dart';

void main() {
  late Directory tempDir;
  final databaseHelper = DatabaseHelper();

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
    tempDir = await Directory.systemTemp.createTemp('ditonton_db_upgrade');
    await databaseFactory.setDatabasesPath(tempDir.path);

    final oldDb = await databaseFactory.openDatabase(
      '${tempDir.path}/ditonton.db',
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) => db.execute(
          'CREATE TABLE watchlist (id INTEGER PRIMARY KEY, title TEXT, '
          'overview TEXT, posterPath TEXT);',
        ),
      ),
    );
    await oldDb.close();
  });

  tearDownAll(() async {
    (await databaseHelper.database)!.close();
    await tempDir.delete(recursive: true);
  });

  test('should add the tv watchlist table when upgrading from v1', () async {
    await databaseHelper.insertWatchlistTv(testTvTable);

    expect(await databaseHelper.getWatchlistTv(), [testTvTable.toJson()]);
  });
}
