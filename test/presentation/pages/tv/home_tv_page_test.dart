import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:ditonton/presentation/pages/tv_list_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/provider_test_helper.dart';
import '../../../helpers/test_helper.mocks.dart';

void main() {
  late MockGetOnTheAirTv getOnTheAirTv;
  late MockGetPopularTv getPopularTv;
  late MockGetTopRatedTv getTopRatedTv;

  setUp(() {
    getOnTheAirTv = MockGetOnTheAirTv();
    getPopularTv = MockGetPopularTv();
    getTopRatedTv = MockGetTopRatedTv();
  });

  void arrange(Future<Either<Failure, List<Tv>>> Function() result) {
    when(getOnTheAirTv.execute()).thenAnswer((_) => result());
    when(getPopularTv.execute()).thenAnswer((_) => result());
    when(getTopRatedTv.execute()).thenAnswer((_) => result());
  }

  void arrangeError() =>
      arrange(() async => const Left(ServerFailure('Failed')));

  Widget makeWidget() => makeTestableWidget(
    const HomeTvPage(),
    overrides: [
      getOnTheAirTvProvider.overrideWithValue(getOnTheAirTv),
      getPopularTvProvider.overrideWithValue(getPopularTv),
      getTopRatedTvProvider.overrideWithValue(getTopRatedTv),
    ],
    onGenerateRoute: echoRoute,
  );

  testWidgets('should fetch all tv categories and show progress bars', (
    tester,
  ) async {
    arrange(pending);

    await tester.pumpWidget(makeWidget());

    verify(getOnTheAirTv.execute()).called(1);
    verify(getPopularTv.execute()).called(1);
    verify(getTopRatedTv.execute()).called(1);
    expect(find.byType(CircularProgressIndicator), findsNWidgets(3));
  });

  testWidgets('should display three poster lists when data is loaded', (
    tester,
  ) async {
    arrange(() async => Right(testTvList));

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.text('On The Air'), findsOneWidget);
    expect(find.text('Popular'), findsOneWidget);
    expect(find.text('Top Rated'), findsOneWidget);
    expect(find.byType(ListView), findsNWidgets(3));
  });

  testWidgets('should display failed text when error', (tester) async {
    arrangeError();

    await tester.pumpWidget(makeWidget());
    await tester.pump();

    expect(find.text('Failed'), findsNWidgets(3));
  });

  testWidgets('should open tv list page when see more is tapped', (
    tester,
  ) async {
    arrangeError();

    await tester.pumpWidget(makeWidget());
    await tester.tap(find.text('See More').at(1));
    await tester.pumpAndSettle();

    expect(
      find.text('route ${TvListPage.routeName} ${TvCategory.popular}'),
      findsOneWidget,
    );
  });

  testWidgets('should open search page when search icon is tapped', (
    tester,
  ) async {
    arrangeError();

    await tester.pumpWidget(makeWidget());
    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();

    expect(find.textContaining('/search-tv'), findsOneWidget);
  });
}
