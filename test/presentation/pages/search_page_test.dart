import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/provider_test_helper.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  late MockSearchMovies searchMovies;

  setUp(() {
    searchMovies = MockSearchMovies();
  });

  Widget makeWidget() => makeTestableWidget(
    SearchPage(),
    overrides: [searchMoviesProvider.overrideWithValue(searchMovies)],
    onGenerateRoute: echoRoute,
  );

  Future<void> search(WidgetTester tester) async {
    await tester.enterText(find.byType(TextField), 'spiderman');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
  }

  testWidgets('should display nothing before searching', (tester) async {
    await tester.pumpWidget(makeWidget());

    expect(find.byType(ListView), findsNothing);
    verifyNever(searchMovies.execute(any));
  });

  testWidgets('should search movies when query is submitted', (tester) async {
    when(searchMovies.execute('spiderman')).thenAnswer((_) => pending());

    await tester.pumpWidget(makeWidget());
    await search(tester);

    verify(searchMovies.execute('spiderman')).called(1);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display movie cards when data is loaded', (tester) async {
    when(searchMovies.execute('spiderman'))
        .thenAnswer((_) async => Right(testMovieList));

    await tester.pumpWidget(makeWidget());
    await search(tester);
    await tester.pump();

    expect(find.byType(MovieCard), findsOneWidget);
  });

  testWidgets('should open movie detail when a card is tapped', (tester) async {
    when(searchMovies.execute('spiderman'))
        .thenAnswer((_) async => Right(testMovieList));

    await tester.pumpWidget(makeWidget());
    await search(tester);
    await tester.pump();
    await tester.tap(find.byType(MovieCard));
    await tester.pumpAndSettle();

    expect(
      find.text('route ${MovieDetailPage.routeName} ${testMovie.id}'),
      findsOneWidget,
    );
  });

  testWidgets('should display nothing when search fails', (tester) async {
    when(searchMovies.execute('spiderman'))
        .thenAnswer((_) async => const Left(ServerFailure('Failed')));

    await tester.pumpWidget(makeWidget());
    await search(tester);
    await tester.pump();

    expect(find.byType(ListView), findsNothing);
  });
}
