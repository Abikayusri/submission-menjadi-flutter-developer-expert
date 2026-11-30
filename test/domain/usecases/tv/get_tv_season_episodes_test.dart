import 'package:dartz/dartz.dart';
import 'package:ditonton/domain/usecases/get_tv_season_episodes.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/test_helper.mocks.dart';

void main() {
  late GetTvSeasonEpisodes usecase;
  late MockTvRepository mockTvRepository;

  setUp(() {
    mockTvRepository = MockTvRepository();
    usecase = GetTvSeasonEpisodes(mockTvRepository);
  });

  const tId = 1399;
  const tSeasonNumber = 1;

  test('should get list of episodes of a season from the repository', () async {
    // arrange
    when(mockTvRepository.getTvSeasonEpisodes(tId, tSeasonNumber))
        .thenAnswer((_) async => Right(testEpisodeList));
    // act
    final result = await usecase.execute(tId, tSeasonNumber);
    // assert
    expect(result, Right(testEpisodeList));
  });
}
