import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/pages/tv_season_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/provider_test_helper.dart';
import '../../../helpers/test_helper.mocks.dart';

void main() {
  late MockGetTvSeasonEpisodes getEpisodes;

  setUp(() {
    getEpisodes = MockGetTvSeasonEpisodes();
  });

  Widget makeWidget() => makeTestableWidget(
    const TvSeasonPage(tvId: 1399, season: testSeason),
    overrides: [getTvSeasonEpisodesProvider.overrideWithValue(getEpisodes)],
  );

  testWidgets('should fetch episodes of the season when page is opened', (
    tester,
  ) async {
    when(getEpisodes.execute(1399, testSeason.seasonNumber))
        .thenAnswer((_) => pending());

    await tester.pumpWidget(makeWidget());

    verify(getEpisodes.execute(1399, testSeason.seasonNumber)).called(1);
    expect(find.text(testSeason.name), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display episodes when data is loaded', (tester) async {
    when(getEpisodes.execute(1399, testSeason.seasonNumber))
        .thenAnswer((_) async => Right(testEpisodeList));

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.text('1. Winter Is Coming'), findsOneWidget);
    expect(find.text(testEpisode.airDate!), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(getEpisodes.execute(1399, testSeason.seasonNumber))
        .thenAnswer((_) async => const Left(ServerFailure('Error message')));

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });
}
