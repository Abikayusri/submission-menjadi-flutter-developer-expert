import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/pages/home_movie_page.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:ditonton/presentation/pages/popular_movies_page.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/pages/top_rated_movies_page.dart';
import 'package:ditonton/presentation/pages/watchlist_movies_page.dart';
import 'package:ditonton/presentation/pages/watchlist_tv_page.dart';
import 'package:ditonton/presentation/pages/about_page.dart';
import 'package:ditonton/presentation/provider/movie_list_notifier.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../dummy_data/dummy_objects.dart';
import 'home_movie_page_test.mocks.dart';

@GenerateMocks([MovieListNotifier])
void main() {
  late MockMovieListNotifier mockNotifier;

  setUp(() {
    mockNotifier = MockMovieListNotifier();
  });

  void arrangeState(RequestState state) {
    when(mockNotifier.nowPlayingState).thenReturn(state);
    when(mockNotifier.popularMoviesState).thenReturn(state);
    when(mockNotifier.topRatedMoviesState).thenReturn(state);
    when(mockNotifier.nowPlayingMovies).thenReturn(testMovieList);
    when(mockNotifier.popularMovies).thenReturn(testMovieList);
    when(mockNotifier.topRatedMovies).thenReturn(testMovieList);
  }

  Widget makeTestableWidget() {
    return ChangeNotifierProvider<MovieListNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(
        home: HomeMoviePage(),
        onGenerateRoute: (settings) => MaterialPageRoute(
          builder: (_) => Text('route ${settings.name} ${settings.arguments}'),
        ),
      ),
    );
  }

  testWidgets('should fetch all movie categories when page is opened', (
    tester,
  ) async {
    arrangeState(RequestState.loading);

    await tester.pumpWidget(makeTestableWidget());
    await tester.pump();

    verify(mockNotifier.fetchNowPlayingMovies());
    verify(mockNotifier.fetchPopularMovies());
    verify(mockNotifier.fetchTopRatedMovies());
    expect(find.byType(CircularProgressIndicator), findsNWidgets(3));
  });

  testWidgets('should display three movie lists when data is loaded', (
    tester,
  ) async {
    arrangeState(RequestState.loaded);

    await tester.pumpWidget(makeTestableWidget());

    expect(find.byType(MovieList), findsNWidgets(3));
  });

  testWidgets('should display failed text when error', (tester) async {
    arrangeState(RequestState.error);

    await tester.pumpWidget(makeTestableWidget());

    expect(find.text('Failed'), findsNWidgets(3));
  });

  testWidgets('should open movie detail when a poster is tapped', (
    tester,
  ) async {
    arrangeState(RequestState.loaded);

    await tester.pumpWidget(makeTestableWidget());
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
      arrangeState(RequestState.error);

      await tester.pumpWidget(makeTestableWidget());
      await tester.tap(find.text('See More').at(entry.key));
      await tester.pumpAndSettle();

      expect(find.text('route ${entry.value} null'), findsOneWidget);
    });
  }

  testWidgets('should open search page from the app bar', (tester) async {
    arrangeState(RequestState.error);

    await tester.pumpWidget(makeTestableWidget());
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
      arrangeState(RequestState.error);

      await tester.pumpWidget(makeTestableWidget());
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(entry.key));
      await tester.pumpAndSettle();

      expect(find.text('route ${entry.value} null'), findsOneWidget);
    });
  }

  testWidgets('should close the drawer when movies is tapped', (tester) async {
    arrangeState(RequestState.error);

    await tester.pumpWidget(makeTestableWidget());
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Movies'));
    await tester.pumpAndSettle();

    expect(find.byType(Drawer), findsNothing);
  });
}
