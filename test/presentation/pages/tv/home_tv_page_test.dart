import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:ditonton/presentation/pages/tv_list_page.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import 'home_tv_page_test.mocks.dart';

@GenerateMocks([TvListNotifier])
void main() {
  late MockTvListNotifier mockNotifier;

  setUp(() {
    mockNotifier = MockTvListNotifier();
  });

  void arrangeState(RequestState state) {
    when(mockNotifier.onTheAirState).thenReturn(state);
    when(mockNotifier.popularState).thenReturn(state);
    when(mockNotifier.topRatedState).thenReturn(state);
    when(mockNotifier.onTheAirTv).thenReturn(testTvList);
    when(mockNotifier.popularTv).thenReturn(testTvList);
    when(mockNotifier.topRatedTv).thenReturn(testTvList);
  }

  Widget makeTestableWidget(Widget body) {
    return ChangeNotifierProvider<TvListNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(
        home: body,
        onGenerateRoute: (settings) => MaterialPageRoute(
          builder: (_) => Text('route ${settings.name} ${settings.arguments}'),
        ),
      ),
    );
  }

  testWidgets('should fetch all tv categories when page is opened', (
    tester,
  ) async {
    arrangeState(RequestState.loading);

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));
    await tester.pump();

    verify(mockNotifier.fetchOnTheAirTv());
    verify(mockNotifier.fetchPopularTv());
    verify(mockNotifier.fetchTopRatedTv());
  });

  testWidgets('should display progress bars when loading', (tester) async {
    arrangeState(RequestState.loading);

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));

    expect(find.byType(CircularProgressIndicator), findsNWidgets(3));
  });

  testWidgets('should display three poster lists when data is loaded', (
    tester,
  ) async {
    arrangeState(RequestState.loaded);

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));

    expect(find.text('On The Air'), findsOneWidget);
    expect(find.text('Popular'), findsOneWidget);
    expect(find.text('Top Rated'), findsOneWidget);
    expect(find.byType(ListView), findsNWidgets(3));
  });

  testWidgets('should display failed text when error', (tester) async {
    arrangeState(RequestState.error);

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));

    expect(find.text('Failed'), findsNWidgets(3));
  });

  testWidgets('should open tv list page when see more is tapped', (
    tester,
  ) async {
    arrangeState(RequestState.error);

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));
    await tester.tap(find.text('See More').at(1));
    await tester.pumpAndSettle();

    expect(
      find.text('route ${TvListPage.routeName} ${TvCategory.popular}'),
      findsOneWidget,
    );
  });

  testWidgets('should open search page when search icon is tapped', (
    tester,
  ) async {
    arrangeState(RequestState.error);

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));
    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();

    expect(find.textContaining('/search-tv'), findsOneWidget);
  });
}
