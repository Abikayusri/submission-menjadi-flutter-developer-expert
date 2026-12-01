import 'package:ditonton/domain/usecases/get_watchlist_status_tv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../helpers/test_helper.mocks.dart';

void main() {
  late GetWatchlistStatusTv usecase;
  late MockTvRepository mockTvRepository;

  setUp(() {
    mockTvRepository = MockTvRepository();
    usecase = GetWatchlistStatusTv(mockTvRepository);
  });

  test('should get watchlist status of tv series from repository', () async {
    // arrange
    when(mockTvRepository.isAddedToWatchList(1399))
        .thenAnswer((_) async => true);
    // act
    final result = await usecase.execute(1399);
    // assert
    expect(result, true);
  });
}
