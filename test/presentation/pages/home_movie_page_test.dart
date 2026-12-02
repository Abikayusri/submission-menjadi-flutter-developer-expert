import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/pages/home_movie_page.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:ditonton/presentation/pages/popular_movies_page.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/pages/top_rated_movies_page.dart';
import 'package:ditonton/presentation/pages/watchlist_movies_page.dart';
import 'package:ditonton/presentation/pages/watchlist_tv_page.dart';
import 'package:ditonton/presentation/pages/about_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/provider_test_helper.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  late MockGetNowPlayingMovies getNowPlayingMovies;
  late MockGetPopularMovies getPopularMovies;
  late MockGetTopRatedMovies getTopRatedMovies;

  setUp(() {
    getNowPlayingMovies = MockGetNowPlayingMovies();
    getPopularMovies = MockGetPopularMovies();
    getTopRatedMovies = MockGetTopRatedMovies();
  });

  void arrange(Future<Either<Failure, List<Movie>>> Function() result) {
    when(getNowPlayingMovies.execute()).thenAnswer((_) => result());
    when(getPopularMovies.execute()).thenAnswer((_) => result());
    when(getTopRatedMovies.execute()).thenAnswer((_) => result());
  }

  void arrangeError() =>
      arrange(() async => const Left(ServerFailure('Failed')));

  Widget makeWidget() => makeTestableWidget(
    HomeMoviePage(),
    overrides: [
      getNowPlayingMoviesProvider.overrideWithValue(getNowPlayingMovies),
      getPopularMoviesProvider.overrideWithValue(getPopularMovies),
      getTopRatedMoviesProvider.overrideWithValue(getTopRatedMovies),
    ],
    onGenerateRoute: echoRoute,
  );

  testWidgets('should fetch all movie categories when page is opened', (
    tester,
  ) async {
    arrange(pending);

    await tester.pumpWidget(makeWidget());

    verify(getNowPlayingMovies.execute()).called(1);
    verify(getPopularMovies.execute()).called(1);
    verify(getTopRatedMovies.execute()).called(1);
    expect(find.byType(CircularProgressIndicator), findsNWidgets(3));
  });

  testWidgets('should display three movie lists when data is loaded', (
    tester,
  ) async {
    arrange(() async => Right(testMovieList));

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.byType(MovieList), findsNWidgets(3));
  });

  testWidgets('should display failed text when error', (tester) async {
    arrangeError();

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.text('Failed'), findsNWidgets(3));
  });

  testWidgets('should open movie detail when a poster is tapped', (
    tester,
  ) async {
    arrange(() async => Right(testMovieList));

    await tester.pumpWidget(makeWidget());
    await tester.pump();
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    expect(
      find.text('route ${MovieDetailPage.routeName} ${testMovie.id}'),
      findsOneWidget,
    );
  });

  final headerRoutes = {
    0: PopularMoviesPage.routeName,
    1: TopRatedMoviesPage.routeName,
  };
  for (final entry in headerRoutes.entries) {
    testWidgets('should open ${entry.value} from see more', (tester) async {
      arrangeError();

      await tester.pumpWidget(makeWidget());
      await tester.tap(find.text('See More').at(entry.key));
      await tester.pumpAndSettle();

      expect(find.text('route ${entry.value} null'), findsOneWidget);
    });
  }

  testWidgets('should open search page from the app bar', (tester) async {
    arrangeError();

    await tester.pumpWidget(makeWidget());
    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();

    expect(find.text('route ${SearchPage.routeName} null'), findsOneWidget);
  });

  final drawerRoutes = {
    'Watchlist': WatchlistMoviesPage.routeName,
    'TV Series': HomeTvPage.routeName,
    'Watchlist TV Series': WatchlistTvPage.routeName,
    'About': AboutPage.routeName,
  };
  for (final entry in drawerRoutes.entries) {
    testWidgets('should open ${entry.value} from the drawer', (tester) async {
      arrangeError();

      await tester.pumpWidget(makeWidget());
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(entry.key));
      await tester.pumpAndSettle();

      expect(find.text('route ${entry.value} null'), findsOneWidget);
    });
  }

  testWidgets('should close the drawer when movies is tapped', (tester) async {
    arrangeError();

    await tester.pumpWidget(makeWidget());
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Movies'));
    await tester.pumpAndSettle();

    expect(find.byType(Drawer), findsNothing);
  });
}
