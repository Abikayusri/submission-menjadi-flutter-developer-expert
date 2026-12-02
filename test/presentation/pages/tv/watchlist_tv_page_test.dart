import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/common/utils.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/watchlist_tv_page.dart';
import 'package:ditonton/presentation/provider/watchlist_tv_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import 'watchlist_tv_page_test.mocks.dart';

@GenerateMocks([WatchlistTvNotifier])
void main() {
  late MockWatchlistTvNotifier mockNotifier;

  setUp(() {
    mockNotifier = MockWatchlistTvNotifier();
  });

  Widget makeTestableWidget(Widget body) {
    return ChangeNotifierProvider<WatchlistTvNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(home: body, navigatorObservers: [routeObserver]),
    );
  }

  testWidgets('should fetch watchlist when page is opened', (tester) async {
    when(mockNotifier.watchlistTvState).thenReturn(RequestState.loading);

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));
    await tester.pump();

    verify(mockNotifier.fetchWatchlistTv());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should refetch watchlist when coming back to page', (
    tester,
  ) async {
    when(mockNotifier.watchlistTvState).thenReturn(RequestState.loaded);
    when(mockNotifier.watchlistTv).thenReturn(<Tv>[]);

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));
    await tester.pump();
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(MaterialPageRoute(builder: (_) => const SizedBox()));
    await tester.pumpAndSettle();
    navigator.pop();
    await tester.pumpAndSettle();

    verify(mockNotifier.fetchWatchlistTv()).called(2);
  });

  testWidgets('should display list when data is loaded', (tester) async {
    when(mockNotifier.watchlistTvState).thenReturn(RequestState.loaded);
    when(mockNotifier.watchlistTv).thenReturn([testWatchlistTv]);

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));

    expect(find.byType(TvCard), findsOneWidget);
  });

  testWidgets('should display empty text when watchlist is empty', (
    tester,
  ) async {
    when(mockNotifier.watchlistTvState).thenReturn(RequestState.loaded);
    when(mockNotifier.watchlistTv).thenReturn(<Tv>[]);

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));

    expect(find.text('No TV series in your watchlist yet'), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(mockNotifier.watchlistTvState).thenReturn(RequestState.error);
    when(mockNotifier.message).thenReturn('Error message');

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });
}
