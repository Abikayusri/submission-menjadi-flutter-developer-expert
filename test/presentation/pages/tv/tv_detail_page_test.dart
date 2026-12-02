import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:ditonton/presentation/pages/tv_season_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/provider_test_helper.dart';
import '../../../helpers/test_helper.mocks.dart';

void main() {
  late MockGetTvDetail getTvDetail;
  late MockGetTvRecommendations getRecommendations;
  late MockGetWatchlistStatusTv getStatus;
  late MockSaveWatchlistTv saveWatchlist;
  late MockRemoveWatchlistTv removeWatchlist;
  late MockGetWatchlistTv getWatchlistTv;

  const id = 1399;

  setUp(() {
    getTvDetail = MockGetTvDetail();
    getRecommendations = MockGetTvRecommendations();
    getStatus = MockGetWatchlistStatusTv();
    saveWatchlist = MockSaveWatchlistTv();
    removeWatchlist = MockRemoveWatchlistTv();
    getWatchlistTv = MockGetWatchlistTv();
    when(getWatchlistTv.execute()).thenAnswer((_) async => const Right(<Tv>[]));
  });

  void arrangeLoaded({
    bool isAdded = false,
    Future<Either<Failure, List<Tv>>> Function()? recommendations,
  }) {
    when(getTvDetail.execute(id)).thenAnswer((_) async => Right(testTvDetail));
    when(getRecommendations.execute(id)).thenAnswer(
      (_) => recommendations?.call() ?? Future.value(const Right(<Tv>[])),
    );
    when(getStatus.execute(id)).thenAnswer((_) async => isAdded);
  }

  Future<void> pumpPage(WidgetTester tester) async {
    await tester.pumpWidget(
      makeTestableWidget(
        const TvDetailPage(id: id),
        overrides: [
          getTvDetailProvider.overrideWithValue(getTvDetail),
          getTvRecommendationsProvider.overrideWithValue(getRecommendations),
          getWatchlistStatusTvProvider.overrideWithValue(getStatus),
          saveWatchlistTvProvider.overrideWithValue(saveWatchlist),
          removeWatchlistTvProvider.overrideWithValue(removeWatchlist),
          getWatchlistTvProvider.overrideWithValue(getWatchlistTv),
        ],
        onGenerateRoute: (settings) =>
            MaterialPageRoute(builder: (_) => Text('route ${settings.name}')),
      ),
    );
    // One frame for the detail, one for the providers its content watches.
    await tester.pump();
    await tester.pump();
  }

  testWidgets('should display progress bar while loading the detail', (
    tester,
  ) async {
    when(getTvDetail.execute(id)).thenAnswer((_) => pending());

    await pumpPage(tester);

    verify(getTvDetail.execute(id)).called(1);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(getTvDetail.execute(id))
        .thenAnswer((_) async => const Left(ServerFailure('Error message')));

    await pumpPage(tester);

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });

  testWidgets('should display tv detail when data is loaded', (tester) async {
    arrangeLoaded();

    await pumpPage(tester);

    expect(find.text(testTvDetail.name), findsOneWidget);
    expect(find.text('Drama'), findsOneWidget);
    expect(find.text('8 Seasons • 73 Episodes'), findsOneWidget);
    expect(find.text(testSeason.name), findsOneWidget);
    expect(find.text('10 Episodes'), findsOneWidget);
  });

  testWidgets('should open season page when season is tapped', (tester) async {
    arrangeLoaded();

    await pumpPage(tester);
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
    arrangeLoaded(recommendations: () async => Right(testTvList));

    await pumpPage(tester);

    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('should display recommendation loading indicator', (
    tester,
  ) async {
    arrangeLoaded(recommendations: pending);

    await pumpPage(tester);

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  testWidgets('should display recommendation error message', (tester) async {
    arrangeLoaded(
      recommendations: () async => const Left(ServerFailure('Error message')),
    );

    await pumpPage(tester);

    expect(find.text('Error message'), findsOneWidget);
  });

  testWidgets('should disable watchlist button until status is loaded', (
    tester,
  ) async {
    arrangeLoaded();
    when(getStatus.execute(id)).thenAnswer((_) => pending());

    await pumpPage(tester);

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('should display add icon when tv not added to watchlist', (
    tester,
  ) async {
    arrangeLoaded();

    await pumpPage(tester);

    expect(find.byIcon(Icons.add), findsOneWidget);
  });

  testWidgets('should display check icon when tv is added to watchlist', (
    tester,
  ) async {
    arrangeLoaded(isAdded: true);

    await pumpPage(tester);

    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('should display snackbar when added to watchlist', (
    tester,
  ) async {
    arrangeLoaded();
    when(saveWatchlist.execute(testTvDetail))
        .thenAnswer((_) async => const Right('Added to Watchlist'));

    await pumpPage(tester);
    when(getStatus.execute(id)).thenAnswer((_) async => true);
    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    await tester.pump();

    verify(saveWatchlist.execute(testTvDetail)).called(1);
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Added to Watchlist'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('should remove from watchlist when tv is already added', (
    tester,
  ) async {
    arrangeLoaded(isAdded: true);
    when(removeWatchlist.execute(testTvDetail))
        .thenAnswer((_) async => const Right('Removed from Watchlist'));

    await pumpPage(tester);
    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    verify(removeWatchlist.execute(testTvDetail)).called(1);
    expect(find.text('Removed from Watchlist'), findsOneWidget);
  });

  testWidgets('should display alert dialog when add to watchlist failed', (
    tester,
  ) async {
    arrangeLoaded();
    when(saveWatchlist.execute(testTvDetail))
        .thenAnswer((_) async => const Left(DatabaseFailure('Failed')));

    await pumpPage(tester);
    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
  });
}
