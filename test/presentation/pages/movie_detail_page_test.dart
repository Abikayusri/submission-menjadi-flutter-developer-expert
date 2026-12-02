import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/presentation/bloc/movie/movie_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_watchlist_status_bloc.dart';
import 'package:ditonton/presentation/bloc/watchlist_status_state.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/bloc_mocks.dart';

void main() {
  late MockMovieDetailBloc detailBloc;
  late MockMovieRecommendationsBloc recommendationsBloc;
  late MockMovieWatchlistStatusBloc watchlistBloc;

  setUp(() {
    detailBloc = MockMovieDetailBloc();
    recommendationsBloc = MockMovieRecommendationsBloc();
    watchlistBloc = MockMovieWatchlistStatusBloc();
  });

  void arrangeLoaded({
    bool isAdded = false,
    RequestState<List<Movie>> recommendations = const RequestLoaded(<Movie>[]),
  }) {
    when(() => detailBloc.state).thenReturn(RequestLoaded(testMovieDetail));
    when(() => recommendationsBloc.state).thenReturn(recommendations);
    when(() => watchlistBloc.state)
        .thenReturn(WatchlistStatusState(isAdded: isAdded));
  }

  Widget makeTestableWidget() {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MovieDetailBloc>.value(value: detailBloc),
        BlocProvider<MovieRecommendationsBloc>.value(
          value: recommendationsBloc,
        ),
        BlocProvider<MovieWatchlistStatusBloc>.value(value: watchlistBloc),
      ],
      child: MaterialApp(
        home: MovieDetailPage(id: 1),
        onGenerateRoute: (settings) => MaterialPageRoute(
          builder: (_) => Text('route ${settings.name} ${settings.arguments}'),
        ),
      ),
    );
  }

  testWidgets('should fetch detail, recommendations and watchlist status', (
    tester,
  ) async {
    when(() => detailBloc.state).thenReturn(const RequestLoading());
    when(() => watchlistBloc.state).thenReturn(const WatchlistStatusState());

    await tester.pumpWidget(makeTestableWidget());

    verify(() => detailBloc.add(const FetchMovieDetail(1))).called(1);
    verify(() => recommendationsBloc.add(const FetchMovieRecommendations(1)))
        .called(1);
    verify(() => watchlistBloc.add(const LoadMovieWatchlistStatus(1)))
        .called(1);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display message when getting detail fails', (
    tester,
  ) async {
    when(() => detailBloc.state).thenReturn(const RequestError('Failed'));
    when(() => watchlistBloc.state).thenReturn(const WatchlistStatusState());

    await tester.pumpWidget(makeTestableWidget());

    expect(find.text('Failed'), findsOneWidget);
  });

  testWidgets('should disable watchlist button until status is loaded', (
    tester,
  ) async {
    arrangeLoaded();
    when(() => watchlistBloc.state).thenReturn(const WatchlistStatusState());

    await tester.pumpWidget(makeTestableWidget());

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets(
    'Watchlist button should display add icon when movie not added to watchlist',
    (tester) async {
      arrangeLoaded();

      await tester.pumpWidget(makeTestableWidget());

      expect(find.byIcon(Icons.add), findsOneWidget);
    },
  );

  testWidgets(
    'Watchlist button should display check icon when movie is added to watchlist',
    (tester) async {
      arrangeLoaded(isAdded: true);

      await tester.pumpWidget(makeTestableWidget());

      expect(find.byIcon(Icons.check), findsOneWidget);
    },
  );

  testWidgets('should add movie to watchlist when button is tapped', (
    tester,
  ) async {
    arrangeLoaded();

    await tester.pumpWidget(makeTestableWidget());
    await tester.tap(find.byType(FilledButton));

    verify(() => watchlistBloc.add(AddMovieToWatchlist(testMovieDetail)))
        .called(1);
  });

  testWidgets('should remove movie from watchlist when already added', (
    tester,
  ) async {
    arrangeLoaded(isAdded: true);

    await tester.pumpWidget(makeTestableWidget());
    await tester.tap(find.byType(FilledButton));

    verify(() => watchlistBloc.add(RemoveMovieFromWatchlist(testMovieDetail)))
        .called(1);
  });

  testWidgets(
    'Watchlist button should display Snackbar when added to watchlist',
    (tester) async {
      arrangeLoaded();
      whenListen(
        watchlistBloc,
        Stream.value(
          const WatchlistStatusState(
            isAdded: true,
            message: 'Added to Watchlist',
          ),
        ),
        initialState: const WatchlistStatusState(),
      );

      await tester.pumpWidget(makeTestableWidget());
      await tester.pump();

      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Added to Watchlist'), findsOneWidget);
    },
  );

  testWidgets(
    'Watchlist button should display AlertDialog when add to watchlist failed',
    (tester) async {
      arrangeLoaded();
      whenListen(
        watchlistBloc,
        Stream.value(
          const WatchlistStatusState(message: 'Failed', isFailure: true),
        ),
        initialState: const WatchlistStatusState(),
      );

      await tester.pumpWidget(makeTestableWidget());
      await tester.pump();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Failed'), findsOneWidget);
    },
  );

  testWidgets('should replace detail page when a recommendation is tapped', (
    tester,
  ) async {
    arrangeLoaded(recommendations: RequestLoaded(testMovieList));

    await tester.pumpWidget(makeTestableWidget());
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

  testWidgets('should display recommendation error message', (tester) async {
    arrangeLoaded(recommendations: const RequestError('Error message'));

    await tester.pumpWidget(makeTestableWidget());

    expect(find.text('Error message'), findsOneWidget);
  });
}
