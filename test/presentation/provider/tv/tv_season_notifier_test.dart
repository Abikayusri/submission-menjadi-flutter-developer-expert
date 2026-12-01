import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_tv_season_episodes.dart';
import 'package:ditonton/presentation/provider/tv_season_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import 'tv_season_notifier_test.mocks.dart';

@GenerateMocks([GetTvSeasonEpisodes])
void main() {
  late TvSeasonNotifier provider;
  late MockGetTvSeasonEpisodes mockGetTvSeasonEpisodes;
  late int listenerCallCount;

  const tId = 1399;
  const tSeasonNumber = 1;

  setUp(() {
    listenerCallCount = 0;
    mockGetTvSeasonEpisodes = MockGetTvSeasonEpisodes();
    provider = TvSeasonNotifier(getTvSeasonEpisodes: mockGetTvSeasonEpisodes)
      ..addListener(() => listenerCallCount++);
  });

  test('should change state to loading when usecase is called', () {
    // arrange
    when(mockGetTvSeasonEpisodes.execute(tId, tSeasonNumber))
        .thenAnswer((_) async => Right(testEpisodeList));
    // act
    provider.fetchEpisodes(tId, tSeasonNumber);
    // assert
    verify(mockGetTvSeasonEpisodes.execute(tId, tSeasonNumber));
    expect(provider.state, RequestState.Loading);
  });

  test(
    'should change episodes data when data is gotten successfully',
    () async {
      // arrange
      when(mockGetTvSeasonEpisodes.execute(tId, tSeasonNumber))
          .thenAnswer((_) async => Right(testEpisodeList));
      // act
      await provider.fetchEpisodes(tId, tSeasonNumber);
      // assert
      expect(provider.state, RequestState.Loaded);
      expect(provider.episodes, testEpisodeList);
      expect(listenerCallCount, 2);
    },
  );

  test('should return error when data is unsuccessful', () async {
    // arrange
    when(mockGetTvSeasonEpisodes.execute(tId, tSeasonNumber))
        .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
    // act
    await provider.fetchEpisodes(tId, tSeasonNumber);
    // assert
    expect(provider.state, RequestState.Error);
    expect(provider.message, 'Server Failure');
    expect(listenerCallCount, 2);
  });
}
