import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/tv/tv_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_watchlist_status_bloc.dart';
import 'package:ditonton/presentation/bloc/watchlist_status_state.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:ditonton/presentation/pages/tv_season_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/bloc_mocks.dart';

void main() {
  late MockTvDetailBloc detailBloc;
  late MockTvRecommendationsBloc recommendationsBloc;
  late MockTvWatchlistStatusBloc watchlistBloc;

  const page = TvDetailPage(id: 1399);

  setUp(() {
    detailBloc = MockTvDetailBloc();
    recommendationsBloc = MockTvRecommendationsBloc();
    watchlistBloc = MockTvWatchlistStatusBloc();
    when(() => watchlistBloc.state).thenReturn(const WatchlistStatusState());
  });

  void arrangeLoaded({
    bool isAdded = false,
    RequestState<List<Tv>> recommendations = const RequestLoaded(<Tv>[]),
  }) {
    when(() => detailBloc.state).thenReturn(RequestLoaded(testTvDetail));
    when(() => recommendationsBloc.state).thenReturn(recommendations);
    when(() => watchlistBloc.state)
        .thenReturn(WatchlistStatusState(isAdded: isAdded));
  }

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TvDetailBloc>.value(value: detailBloc),
        BlocProvider<TvRecommendationsBloc>.value(value: recommendationsBloc),
        BlocProvider<TvWatchlistStatusBloc>.value(value: watchlistBloc),
      ],
      child: MaterialApp(
        home: body,
        onGenerateRoute: (settings) =>
            MaterialPageRoute(builder: (_) => Text('route ${settings.name}')),
      ),
    );
  }

  testWidgets('should fetch detail, recommendations and watchlist status', (
    tester,
  ) async {
    when(() => detailBloc.state).thenReturn(const RequestLoading());

    await tester.pumpWidget(makeTestableWidget(page));

    verify(() => detailBloc.add(const FetchTvDetail(1399))).called(1);
    verify(() => recommendationsBloc.add(const FetchTvRecommendations(1399)))
        .called(1);
    verify(() => watchlistBloc.add(const LoadTvWatchlistStatus(1399)))
        .called(1);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(() => detailBloc.state)
        .thenReturn(const RequestError('Error message'));

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });

  testWidgets('should display tv detail when data is loaded', (tester) async {
    arrangeLoaded();

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.text(testTvDetail.name), findsOneWidget);
    expect(find.text('Drama'), findsOneWidget);
    expect(find.text('8 Seasons • 73 Episodes'), findsOneWidget);
    expect(find.text(testSeason.name), findsOneWidget);
    expect(find.text('10 Episodes'), findsOneWidget);
  });

  testWidgets('should open season page when season is tapped', (tester) async {
    arrangeLoaded();

    await tester.pumpWidget(makeTestableWidget(page));
    final seasonItem = find.ancestor(
      of: find.text(testSeason.name),
      matching: find.byType(InkWell),
    );
    tester.widget<InkWell>(seasonItem).onTap!();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('route ${TvSeasonPage.routeName}'), findsOneWidget);
  });

  testWidgets('should display recommendations when loaded', (tester) async {
    arrangeLoaded(recommendations: RequestLoaded(testTvList));

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('should display recommendation loading indicator', (
    tester,
  ) async {
    arrangeLoaded(recommendations: const RequestLoading());

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  testWidgets('should display recommendation error message', (tester) async {
    arrangeLoaded(recommendations: const RequestError('Error message'));

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.text('Error message'), findsOneWidget);
  });

  testWidgets('should display nothing when recommendations are empty state', (
    tester,
  ) async {
    arrangeLoaded(recommendations: const RequestEmpty());

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.text('Recommendations'), findsOneWidget);
  });

  testWidgets('should disable watchlist button until status is loaded', (
    tester,
  ) async {
    arrangeLoaded();
    when(() => watchlistBloc.state).thenReturn(const WatchlistStatusState());

    await tester.pumpWidget(makeTestableWidget(page));

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('should display add icon when tv not added to watchlist', (
    tester,
  ) async {
    arrangeLoaded();

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byIcon(Icons.add), findsOneWidget);
  });

  testWidgets('should display check icon when tv is added to watchlist', (
    tester,
  ) async {
    arrangeLoaded(isAdded: true);

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('should add tv to watchlist when button is tapped', (
    tester,
  ) async {
    arrangeLoaded();

    await tester.pumpWidget(makeTestableWidget(page));
    await tester.tap(find.byType(FilledButton));

    verify(() => watchlistBloc.add(AddTvToWatchlist(testTvDetail))).called(1);
  });

  testWidgets('should remove from watchlist when tv is already added', (
    tester,
  ) async {
    arrangeLoaded(isAdded: true);

    await tester.pumpWidget(makeTestableWidget(page));
    await tester.tap(find.byType(FilledButton));

    verify(() => watchlistBloc.add(RemoveTvFromWatchlist(testTvDetail)))
        .called(1);
  });

  testWidgets('should display snackbar when added to watchlist', (
    tester,
  ) async {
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

    await tester.pumpWidget(makeTestableWidget(page));
    await tester.pump();

    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Added to Watchlist'), findsOneWidget);
  });

  testWidgets('should display alert dialog when add to watchlist failed', (
    tester,
  ) async {
    arrangeLoaded();
    whenListen(
      watchlistBloc,
      Stream.value(
        const WatchlistStatusState(message: 'Failed', isFailure: true),
      ),
      initialState: const WatchlistStatusState(),
    );

    await tester.pumpWidget(makeTestableWidget(page));
    await tester.pump();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
  });
}
