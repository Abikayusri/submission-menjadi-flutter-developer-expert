import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/presentation/bloc/movie/movie_search_bloc.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/bloc_mocks.dart';

void main() {
  late MockMovieSearchBloc mockBloc;

  setUp(() {
    mockBloc = MockMovieSearchBloc();
  });

  Widget makeTestableWidget() {
    return BlocProvider<MovieSearchBloc>.value(
      value: mockBloc,
      child: MaterialApp(
        home: SearchPage(),
        onGenerateRoute: (settings) => MaterialPageRoute(
          builder: (_) => Text('route ${settings.name} ${settings.arguments}'),
        ),
      ),
    );
  }

  testWidgets('should search movies when query is submitted', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestEmpty());

    await tester.pumpWidget(makeTestableWidget());
    await tester.enterText(find.byType(TextField), 'spiderman');
    await tester.testTextInput.receiveAction(TextInputAction.search);

    verify(() => mockBloc.add(const MovieSearchSubmitted('spiderman')))
        .called(1);
  });

  testWidgets('should display progress bar when loading', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestLoading());

    await tester.pumpWidget(makeTestableWidget());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display movie cards when data is loaded', (tester) async {
    when(() => mockBloc.state).thenReturn(RequestLoaded(testMovieList));

    await tester.pumpWidget(makeTestableWidget());

    expect(find.byType(MovieCard), findsOneWidget);
  });

  testWidgets('should open movie detail when a card is tapped', (tester) async {
    when(() => mockBloc.state).thenReturn(RequestLoaded(testMovieList));

    await tester.pumpWidget(makeTestableWidget());
    await tester.tap(find.byType(MovieCard));
    await tester.pumpAndSettle();

    expect(
      find.text('route ${MovieDetailPage.routeName} ${testMovie.id}'),
      findsOneWidget,
    );
  });

  testWidgets('should display nothing when search fails', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestError('Failed'));

    await tester.pumpWidget(makeTestableWidget());

    expect(find.byType(ListView), findsNothing);
  });
}
