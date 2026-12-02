import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/pages/watchlist_movies_page.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/provider_test_helper.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  late MockGetWatchlistMovies useCase;

  setUp(() {
    useCase = MockGetWatchlistMovies();
  });

  Widget makeWidget() => makeTestableWidget(
    WatchlistMoviesPage(),
    overrides: [getWatchlistMoviesProvider.overrideWithValue(useCase)],
  );

  testWidgets('Page should display center progress bar when loading', (
    tester,
  ) async {
    when(useCase.execute()).thenAnswer((_) => pending());

    await tester.pumpWidget(makeWidget());

    expect(find.byType(Center), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Page should display movie cards when data is loaded', (
    tester,
  ) async {
    when(useCase.execute()).thenAnswer((_) async => Right(testMovieList));

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(MovieCard), findsOneWidget);
  });

  testWidgets('Page should display text with message when Error', (
    tester,
  ) async {
    when(useCase.execute())
        .thenAnswer((_) async => const Left(ServerFailure('Error message')));

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.byKey(Key('error_message')), findsOneWidget);
    expect(find.text('Error message'), findsOneWidget);
  });
}
