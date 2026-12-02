import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/presentation/cubit/movie/movie_list_cubits.dart';
import 'package:ditonton/presentation/pages/home_movie_page.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:ditonton/presentation/pages/popular_movies_page.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/pages/top_rated_movies_page.dart';
import 'package:ditonton/presentation/pages/watchlist_movies_page.dart';
import 'package:ditonton/presentation/pages/watchlist_tv_page.dart';
import 'package:ditonton/presentation/pages/about_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/cubit_mocks.dart';

void main() {
  late MockNowPlayingMoviesCubit nowPlayingBloc;
  late MockPopularMoviesCubit popularBloc;
  late MockTopRatedMoviesCubit topRatedBloc;

  setUp(() {
    nowPlayingBloc = MockNowPlayingMoviesCubit();
    popularBloc = MockPopularMoviesCubit();
    topRatedBloc = MockTopRatedMoviesCubit();
  });

  void arrangeState(RequestState<List<Movie>> state) {
    when(() => nowPlayingBloc.state).thenReturn(state);
    when(() => popularBloc.state).thenReturn(state);
    when(() => topRatedBloc.state).thenReturn(state);
  }

  Widget makeTestableWidget() {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NowPlayingMoviesCubit>.value(value: nowPlayingBloc),
        BlocProvider<PopularMoviesCubit>.value(value: popularBloc),
        BlocProvider<TopRatedMoviesCubit>.value(value: topRatedBloc),
      ],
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
    arrangeState(const RequestLoading());

    await tester.pumpWidget(makeTestableWidget());

    verify(() => nowPlayingBloc.fetch()).called(1);
    verify(() => popularBloc.fetch()).called(1);
    verify(() => topRatedBloc.fetch()).called(1);
    expect(find.byType(CircularProgressIndicator), findsNWidgets(3));
  });

  testWidgets('should display three movie lists when data is loaded', (
    tester,
  ) async {
    arrangeState(RequestLoaded(testMovieList));

    await tester.pumpWidget(makeTestableWidget());

    expect(find.byType(MovieList), findsNWidgets(3));
  });

  testWidgets('should display failed text when error', (tester) async {
    arrangeState(const RequestError('Failed'));

    await tester.pumpWidget(makeTestableWidget());

    expect(find.text('Failed'), findsNWidgets(3));
  });

  testWidgets('should open movie detail when a poster is tapped', (
    tester,
  ) async {
    arrangeState(RequestLoaded(testMovieList));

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
      arrangeState(const RequestError('Failed'));

      await tester.pumpWidget(makeTestableWidget());
      await tester.tap(find.text('See More').at(entry.key));
      await tester.pumpAndSettle();

      expect(find.text('route ${entry.value} null'), findsOneWidget);
    });
  }

  testWidgets('should open search page from the app bar', (tester) async {
    arrangeState(const RequestError('Failed'));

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
      arrangeState(const RequestError('Failed'));

      await tester.pumpWidget(makeTestableWidget());
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(entry.key));
      await tester.pumpAndSettle();

      expect(find.text('route ${entry.value} null'), findsOneWidget);
    });
  }

  testWidgets('should close the drawer when movies is tapped', (tester) async {
    arrangeState(const RequestError('Failed'));

    await tester.pumpWidget(makeTestableWidget());
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Movies'));
    await tester.pumpAndSettle();

    expect(find.byType(Drawer), findsNothing);
  });
}
