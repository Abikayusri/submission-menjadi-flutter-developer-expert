import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/pages/tv_season_page.dart';
import 'package:ditonton/presentation/provider/tv_season_notifier.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import 'tv_season_page_test.mocks.dart';

@GenerateMocks([TvSeasonNotifier])
void main() {
  late MockTvSeasonNotifier mockNotifier;

  const page = TvSeasonPage(tvId: 1399, season: testSeason);

  setUp(() {
    mockNotifier = MockTvSeasonNotifier();
  });

  Widget makeTestableWidget(Widget body) {
    return ChangeNotifierProvider<TvSeasonNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(home: body),
    );
  }

  testWidgets('should fetch episodes of the season when page is opened', (
    tester,
  ) async {
    when(mockNotifier.state).thenReturn(RequestState.loading);

    await tester.pumpWidget(makeTestableWidget(page));
    await tester.pump();

    verify(mockNotifier.fetchEpisodes(1399, testSeason.seasonNumber));
    expect(find.text(testSeason.name), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display episodes when data is loaded', (tester) async {
    when(mockNotifier.state).thenReturn(RequestState.loaded);
    when(mockNotifier.episodes).thenReturn(testEpisodeList);

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.text('1. Winter Is Coming'), findsOneWidget);
    expect(find.text(testEpisode.airDate!), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(mockNotifier.state).thenReturn(RequestState.error);
    when(mockNotifier.message).thenReturn('Error message');

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });
}
