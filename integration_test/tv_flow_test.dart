import 'package:ditonton/main.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:ditonton/presentation/widgets/tv_poster_list.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // Network images keep spinners running, so pumpAndSettle would never return.
  Future<void> pumpUntilFound(
    WidgetTester tester,
    Finder finder, {
    Duration timeout = const Duration(seconds: 30),
  }) async {
    final end = DateTime.now().add(timeout);
    while (DateTime.now().isBefore(end)) {
      await tester.pump(const Duration(milliseconds: 200));
      if (finder.evaluate().isNotEmpty) return;
    }
    final texts = find
        .byType(Text)
        .evaluate()
        .map((e) => (e.widget as Text).data)
        .whereType<String>()
        .join(' | ');
    throw TestFailure('Timed out waiting for $finder. On screen: $texts');
  }

  Future<void> pumpUntilGone(WidgetTester tester, Finder finder) async {
    final end = DateTime.now().add(const Duration(seconds: 10));
    while (DateTime.now().isBefore(end)) {
      await tester.pump(const Duration(milliseconds: 200));
      if (finder.evaluate().isEmpty) return;
    }
    throw TestFailure('Timed out waiting for $finder to disappear');
  }

  Future<void> openFromDrawer(WidgetTester tester, String menu) async {
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text(menu));
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> tapWatchlistButton(WidgetTester tester, String message) async {
    // The button stays disabled until the watchlist status has loaded.
    final button = find.byWidgetPredicate(
      (widget) => widget is FilledButton && widget.onPressed != null,
    );
    await pumpUntilFound(tester, button);
    await tester.tap(button);
    await pumpUntilFound(tester, find.text(message));
  }

  testWidgets('add a tv series to the watchlist and remove it again', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(retry: (retryCount, error) => null, child: MyApp()),
    );
    await openFromDrawer(tester, 'TV Series');

    await pumpUntilFound(tester, find.byType(TvPosterList));
    final firstPoster = find
        .descendant(
          of: find.byType(TvPosterList).first,
          matching: find.byType(InkWell),
        )
        .first;
    await tester.tap(firstPoster);

    await tapWatchlistButton(tester, 'Added to Watchlist');
    expect(find.byIcon(Icons.check), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await pumpUntilGone(tester, find.byType(TvDetailPage));
    await tester.tap(find.byType(BackButton));
    await pumpUntilGone(tester, find.byType(HomeTvPage));
    await openFromDrawer(tester, 'Watchlist TV Series');

    await pumpUntilFound(tester, find.byType(TvCard));
    expect(find.byType(TvCard), findsOneWidget);

    await tester.tap(find.byType(TvCard));
    await tapWatchlistButton(tester, 'Removed from Watchlist');
    expect(find.byIcon(Icons.add), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await pumpUntilFound(
      tester,
      find.text('No TV series in your watchlist yet'),
    );
  });

  testWidgets('search tv series by title', (tester) async {
    await tester.pumpWidget(
      ProviderScope(retry: (retryCount, error) => null, child: MyApp()),
    );
    await openFromDrawer(tester, 'TV Series');

    await tester.tap(find.byIcon(Icons.search));
    await tester.pump(const Duration(seconds: 1));
    await tester.enterText(find.byType(TextField), 'Game of Thrones');
    await tester.testTextInput.receiveAction(TextInputAction.search);

    await pumpUntilFound(tester, find.byType(TvCard));
    expect(find.text('Game of Thrones'), findsWidgets);
  });
}
