import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/provider_test_helper.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  late MockGetMovieDetail getMovieDetail;
  late MockGetMovieRecommendations getRecommendations;
  late MockGetWatchListStatus getWatchListStatus;
  late MockSaveWatchlist saveWatchlist;
  late MockRemoveWatchlist removeWatchlist;
  late MockGetWatchlistMovies getWatchlistMovies;

  final id = testMovieDetail.id;

  setUp(() {
    getMovieDetail = MockGetMovieDetail();
    getRecommendations = MockGetMovieRecommendations();
    getWatchListStatus = MockGetWatchListStatus();
    saveWatchlist = MockSaveWatchlist();
    removeWatchlist = MockRemoveWatchlist();
    getWatchlistMovies = MockGetWatchlistMovies();
    when(getWatchlistMovies.execute())
        .thenAnswer((_) async => const Right(<Movie>[]));
  });

  void arrangeLoaded({
    bool isAdded = false,
    Either<Failure, List<Movie>> recommendations = const Right(<Movie>[]),
  }) {
    when(getMovieDetail.execute(id))
        .thenAnswer((_) async => Right(testMovieDetail));
    when(getRecommendations.execute(id))
        .thenAnswer((_) async => recommendations);
    when(getWatchListStatus.execute(id)).thenAnswer((_) async => isAdded);
  }

  Future<void> pumpPage(WidgetTester tester) async {
    await tester.pumpWidget(
      makeTestableWidget(
        MovieDetailPage(id: id),
        overrides: [
          getMovieDetailProvider.overrideWithValue(getMovieDetail),
          getMovieRecommendationsProvider.overrideWithValue(getRecommendations),
          getWatchListStatusProvider.overrideWithValue(getWatchListStatus),
          saveWatchlistProvider.overrideWithValue(saveWatchlist),
          removeWatchlistProvider.overrideWithValue(removeWatchlist),
          getWatchlistMoviesProvider.overrideWithValue(getWatchlistMovies),
        ],
        onGenerateRoute: echoRoute,
      ),
    );
    // One frame for the detail, one for the providers its content watches.
    await tester.pump();
    await tester.pump();
  }

  testWidgets('should display progress bar while loading the detail', (
    tester,
  ) async {
    when(getMovieDetail.execute(id)).thenAnswer((_) => pending());

    await pumpPage(tester);

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display message when getting detail fails', (
    tester,
  ) async {
    when(getMovieDetail.execute(id))
        .thenAnswer((_) async => const Left(ServerFailure('Failed')));

    await pumpPage(tester);

    expect(find.text('Failed'), findsOneWidget);
  });

  testWidgets('should disable watchlist button until status is loaded', (
    tester,
  ) async {
    arrangeLoaded();
    when(getWatchListStatus.execute(id)).thenAnswer((_) => pending());

    await pumpPage(tester);

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets(
    'Watchlist button should display add icon when movie not added to watchlist',
    (tester) async {
      arrangeLoaded();

      await pumpPage(tester);

      expect(find.byIcon(Icons.add), findsOneWidget);
    },
  );

  testWidgets(
    'Watchlist button should display check icon when movie is added to watchlist',
    (tester) async {
      arrangeLoaded(isAdded: true);

      await pumpPage(tester);

      expect(find.byIcon(Icons.check), findsOneWidget);
    },
  );

  testWidgets(
    'Watchlist button should display Snackbar when added to watchlist',
    (tester) async {
      arrangeLoaded();
      when(saveWatchlist.execute(testMovieDetail))
          .thenAnswer((_) async => const Right('Added to Watchlist'));

      await pumpPage(tester);
      when(getWatchListStatus.execute(id)).thenAnswer((_) async => true);
      await tester.tap(find.byType(FilledButton));
      await tester.pump();
      await tester.pump();

      verify(saveWatchlist.execute(testMovieDetail)).called(1);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Added to Watchlist'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsOneWidget);
    },
  );

  testWidgets('should remove movie from watchlist when already added', (
    tester,
  ) async {
    arrangeLoaded(isAdded: true);
    when(removeWatchlist.execute(testMovieDetail))
        .thenAnswer((_) async => const Right('Removed from Watchlist'));

    await pumpPage(tester);
    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    verify(removeWatchlist.execute(testMovieDetail)).called(1);
    expect(find.text('Removed from Watchlist'), findsOneWidget);
  });

  testWidgets(
    'Watchlist button should display AlertDialog when add to watchlist failed',
    (tester) async {
      arrangeLoaded();
      when(saveWatchlist.execute(testMovieDetail))
          .thenAnswer((_) async => const Left(DatabaseFailure('Failed')));

      await pumpPage(tester);
      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Failed'), findsOneWidget);
    },
  );

  testWidgets('should replace detail page when a recommendation is tapped', (
    tester,
  ) async {
    arrangeLoaded(recommendations: Right(testMovieList));

    await pumpPage(tester);
    final poster = find.descendant(
      of: find.byType(ListView),
      matching: find.byType(InkWell),
    );
    tester.widget<InkWell>(poster).onTap!();
    await tester.pumpAndSettle();

    expect(
      find.text('route ${MovieDetailPage.routeName} ${testMovie.id}'),
      findsOneWidget,
    );
  });

  testWidgets('should display recommendation loading indicator', (
    tester,
  ) async {
    arrangeLoaded();
    when(getRecommendations.execute(id)).thenAnswer((_) => pending());

    await pumpPage(tester);

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  testWidgets('should display recommendation error message', (tester) async {
    arrangeLoaded(recommendations: const Left(ServerFailure('Error message')));

    await pumpPage(tester);

    expect(find.text('Error message'), findsOneWidget);
  });
}
