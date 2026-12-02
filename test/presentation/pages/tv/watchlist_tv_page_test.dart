import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/pages/watchlist_tv_page.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/provider_test_helper.dart';
import '../../../helpers/test_helper.mocks.dart';

void main() {
  late MockGetWatchlistTv getWatchlistTv;

  setUp(() {
    getWatchlistTv = MockGetWatchlistTv();
  });

  Widget makeWidget() => makeTestableWidget(
    const WatchlistTvPage(),
    overrides: [getWatchlistTvProvider.overrideWithValue(getWatchlistTv)],
  );

  testWidgets('should fetch watchlist when page is opened', (tester) async {
    when(getWatchlistTv.execute()).thenAnswer((_) => pending());

    await tester.pumpWidget(makeWidget());

    verify(getWatchlistTv.execute()).called(1);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display list when data is loaded', (tester) async {
    when(getWatchlistTv.execute())
        .thenAnswer((_) async => const Right([testWatchlistTv]));

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.byType(TvCard), findsOneWidget);
  });

  testWidgets('should display empty text when watchlist is empty', (
    tester,
  ) async {
    when(getWatchlistTv.execute()).thenAnswer((_) async => const Right(<Tv>[]));

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.text('No TV series in your watchlist yet'), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(getWatchlistTv.execute())
        .thenAnswer((_) async => const Left(ServerFailure('Error message')));

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });
}
