import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/search_tv_page.dart';
import 'package:ditonton/presentation/provider/tv_search_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import 'search_tv_page_test.mocks.dart';

@GenerateMocks([TvSearchNotifier])
void main() {
  late MockTvSearchNotifier mockNotifier;

  setUp(() {
    mockNotifier = MockTvSearchNotifier();
  });

  Widget makeTestableWidget(Widget body) {
    return ChangeNotifierProvider<TvSearchNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(home: body),
    );
  }

  testWidgets('should search tv when query is submitted', (tester) async {
    when(mockNotifier.state).thenReturn(RequestState.empty);

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));
    await tester.enterText(find.byType(TextField), 'game of thrones');
    await tester.testTextInput.receiveAction(TextInputAction.search);

    verify(mockNotifier.fetchTvSearch('game of thrones'));
  });

  testWidgets('should display progress bar when loading', (tester) async {
    when(mockNotifier.state).thenReturn(RequestState.loading);

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display result when data is loaded', (tester) async {
    when(mockNotifier.state).thenReturn(RequestState.loaded);
    when(mockNotifier.searchResult).thenReturn(testTvList);

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(find.byType(TvCard), findsOneWidget);
  });

  testWidgets('should display empty text when result is empty', (tester) async {
    when(mockNotifier.state).thenReturn(RequestState.loaded);
    when(mockNotifier.searchResult).thenReturn(<Tv>[]);

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(find.text('No TV series found'), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(mockNotifier.state).thenReturn(RequestState.error);
    when(mockNotifier.message).thenReturn('Error message');

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });
}
