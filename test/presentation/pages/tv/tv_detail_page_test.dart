import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:ditonton/presentation/pages/tv_season_page.dart';
import 'package:ditonton/presentation/provider/tv_detail_notifier.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import 'tv_detail_page_test.mocks.dart';

@GenerateMocks([TvDetailNotifier])
void main() {
  late MockTvDetailNotifier mockNotifier;

  const page = TvDetailPage(id: 1399);

  setUp(() {
    mockNotifier = MockTvDetailNotifier();
  });

  void arrangeLoaded({
    bool isAdded = false,
    RequestState recommendationState = RequestState.loaded,
  }) {
    when(mockNotifier.tvState).thenReturn(RequestState.loaded);
    when(mockNotifier.tv).thenReturn(testTvDetail);
    when(mockNotifier.recommendationState).thenReturn(recommendationState);
    when(mockNotifier.recommendations).thenReturn(<Tv>[]);
    when(mockNotifier.isAddedToWatchlist).thenReturn(isAdded);
    when(mockNotifier.message).thenReturn('Error message');
  }

  Widget makeTestableWidget(Widget body) {
    return ChangeNotifierProvider<TvDetailNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(
        home: body,
        onGenerateRoute: (settings) =>
            MaterialPageRoute(builder: (_) => Text('route ${settings.name}')),
      ),
    );
  }

  testWidgets('should fetch detail and watchlist status when page is opened', (
    tester,
  ) async {
    when(mockNotifier.tvState).thenReturn(RequestState.loading);

    await tester.pumpWidget(makeTestableWidget(page));
    await tester.pump();

    verify(mockNotifier.fetchTvDetail(1399));
    verify(mockNotifier.loadWatchlistStatus(1399));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(mockNotifier.tvState).thenReturn(RequestState.error);
    when(mockNotifier.message).thenReturn('Error message');

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });

  testWidgets('should display tv detail when data is loaded', (tester) async {
    arrangeLoaded();

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.text(testTvDetail.name), findsOneWidget);
    expect(find.text('Drama'), findsOneWidget);
    expect(find.text('8 Seasons • 73 Episodes'), findsOneWidget);
    expect(find.text(testSeason.name), findsOneWidget);
    expect(find.text('10 Episodes'), findsOneWidget);
  });

  testWidgets('should open season page when season is tapped', (tester) async {
    arrangeLoaded();

    await tester.pumpWidget(makeTestableWidget(page));
    final seasonItem = find.ancestor(
      of: find.text(testSeason.name),
      matching: find.byType(InkWell),
    );
    tester.widget<InkWell>(seasonItem).onTap!();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('route ${TvSeasonPage.routeName}'), findsOneWidget);
  });

  testWidgets('should display recommendation error message', (tester) async {
    arrangeLoaded(recommendationState: RequestState.error);

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.text('Error message'), findsOneWidget);
  });

  testWidgets('should display add icon when tv not added to watchlist', (
    tester,
  ) async {
    arrangeLoaded();

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byIcon(Icons.add), findsOneWidget);
  });

  testWidgets('should display check icon when tv is added to watchlist', (
    tester,
  ) async {
    arrangeLoaded(isAdded: true);

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('should display snackbar when added to watchlist', (
    tester,
  ) async {
    arrangeLoaded();
    when(mockNotifier.watchlistMessage).thenReturn('Added to Watchlist');

    await tester.pumpWidget(makeTestableWidget(page));
    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    verify(mockNotifier.addWatchlist(testTvDetail));
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Added to Watchlist'), findsOneWidget);
  });

  testWidgets('should remove from watchlist when tv is already added', (
    tester,
  ) async {
    arrangeLoaded(isAdded: true);
    when(mockNotifier.watchlistMessage).thenReturn('Removed from Watchlist');

    await tester.pumpWidget(makeTestableWidget(page));
    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    verify(mockNotifier.removeFromWatchlist(testTvDetail));
    expect(find.text('Removed from Watchlist'), findsOneWidget);
  });

  testWidgets('should display alert dialog when add to watchlist failed', (
    tester,
  ) async {
    arrangeLoaded();
    when(mockNotifier.watchlistMessage).thenReturn('Failed');

    await tester.pumpWidget(makeTestableWidget(page));
    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
  });
}
