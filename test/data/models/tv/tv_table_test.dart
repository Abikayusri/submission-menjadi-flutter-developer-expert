import 'package:ditonton/data/models/tv_table.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../dummy_data/dummy_tv_objects.dart';

void main() {
  test('should create TvTable from TvDetail entity', () {
    expect(TvTable.fromEntity(testTvDetail), testTvTable);
  });

  test('should create TvTable from database map', () {
    expect(TvTable.fromMap(testTvMap), testTvTable);
  });

  test('should return a map containing proper data', () {
    expect(testTvTable.toJson(), testTvMap);
  });

  test('should convert to Tv entity', () {
    expect(testTvTable.toEntity(), testWatchlistTv);
  });
}
