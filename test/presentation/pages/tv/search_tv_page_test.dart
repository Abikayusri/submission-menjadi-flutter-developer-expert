import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/tv/tv_search_bloc.dart';
import 'package:ditonton/presentation/pages/search_tv_page.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/bloc_mocks.dart';

void main() {
  late MockTvSearchBloc mockBloc;

  setUp(() {
    mockBloc = MockTvSearchBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return BlocProvider<TvSearchBloc>.value(
      value: mockBloc,
      child: MaterialApp(home: body),
    );
  }

  testWidgets('should search tv when query is submitted', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestEmpty());

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));
    await tester.enterText(find.byType(TextField), 'game of thrones');
    await tester.testTextInput.receiveAction(TextInputAction.search);

    verify(() => mockBloc.add(const TvSearchSubmitted('game of thrones')))
        .called(1);
  });

  testWidgets('should display progress bar when loading', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestLoading());

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display result when data is loaded', (tester) async {
    when(() => mockBloc.state).thenReturn(RequestLoaded(testTvList));

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(find.byType(TvCard), findsOneWidget);
  });

  testWidgets('should display empty text when result is empty', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestLoaded(<Tv>[]));

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(find.text('No TV series found'), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestError('Error message'));

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });
}
