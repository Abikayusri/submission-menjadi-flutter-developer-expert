import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/pages/tv_list_page.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import 'tv_list_page_test.mocks.dart';

@GenerateMocks([TvListNotifier])
void main() {
  late MockTvListNotifier mockNotifier;

  setUp(() {
    mockNotifier = MockTvListNotifier();
    when(mockNotifier.onTheAirTv).thenReturn(testTvList);
    when(mockNotifier.popularTv).thenReturn(testTvList);
    when(mockNotifier.topRatedTv).thenReturn(testTvList);
    when(mockNotifier.message).thenReturn('Error message');
  });

  Widget makeTestableWidget(Widget body) {
    return ChangeNotifierProvider<TvListNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(home: body),
    );
  }

  group('on the air', () {
    const page = TvListPage(category: TvCategory.onTheAir);

    testWidgets('should fetch data and show title', (tester) async {
      when(mockNotifier.onTheAirState).thenReturn(RequestState.loading);

      await tester.pumpWidget(makeTestableWidget(page));
      await tester.pump();

      verify(mockNotifier.fetchOnTheAirTv());
      expect(find.text('On The Air TV Series'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display list when data is loaded', (tester) async {
      when(mockNotifier.onTheAirState).thenReturn(RequestState.loaded);

      await tester.pumpWidget(makeTestableWidget(page));

      expect(find.byType(TvCard), findsOneWidget);
    });
  });

  group('popular', () {
    const page = TvListPage(category: TvCategory.popular);

    testWidgets('should fetch data when page is opened', (tester) async {
      when(mockNotifier.popularState).thenReturn(RequestState.loading);

      await tester.pumpWidget(makeTestableWidget(page));
      await tester.pump();

      verify(mockNotifier.fetchPopularTv());
    });

    testWidgets('should display list when data is loaded', (tester) async {
      when(mockNotifier.popularState).thenReturn(RequestState.loaded);

      await tester.pumpWidget(makeTestableWidget(page));

      expect(find.byType(ListView), findsOneWidget);
      expect(find.text(testTv.name), findsOneWidget);
    });

    testWidgets('should display error message when error', (tester) async {
      when(mockNotifier.popularState).thenReturn(RequestState.error);

      await tester.pumpWidget(makeTestableWidget(page));

      expect(find.byKey(const Key('error_message')), findsOneWidget);
      expect(find.text('Error message'), findsOneWidget);
    });
  });

  group('top rated', () {
    const page = TvListPage(category: TvCategory.topRated);

    testWidgets('should fetch data when page is opened', (tester) async {
      when(mockNotifier.topRatedState).thenReturn(RequestState.loading);

      await tester.pumpWidget(makeTestableWidget(page));
      await tester.pump();

      verify(mockNotifier.fetchTopRatedTv());
    });

    testWidgets('should display list when data is loaded', (tester) async {
      when(mockNotifier.topRatedState).thenReturn(RequestState.loaded);

      await tester.pumpWidget(makeTestableWidget(page));

      expect(find.byType(TvCard), findsOneWidget);
    });
  });
}
