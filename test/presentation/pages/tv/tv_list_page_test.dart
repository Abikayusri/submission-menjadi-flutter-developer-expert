import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/pages/tv_list_page.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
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

  Widget makeWidget(TvCategory category) => makeTestableWidget(
    TvListPage(category: category),
    overrides: [
      getOnTheAirTvProvider.overrideWithValue(getOnTheAirTv),
      getPopularTvProvider.overrideWithValue(getPopularTv),
      getTopRatedTvProvider.overrideWithValue(getTopRatedTv),
    ],
  );

  group('on the air', () {
    testWidgets('should fetch data and show title', (tester) async {
      when(getOnTheAirTv.execute()).thenAnswer((_) => pending());

      await tester.pumpWidget(makeWidget(TvCategory.onTheAir));

      verify(getOnTheAirTv.execute()).called(1);
      expect(find.text('On The Air TV Series'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display list when data is loaded', (tester) async {
      when(getOnTheAirTv.execute()).thenAnswer((_) async => Right(testTvList));

      await tester.pumpWidget(makeWidget(TvCategory.onTheAir));
      await tester.pump();

      expect(find.byType(TvCard), findsOneWidget);
    });
  });

  group('popular', () {
    testWidgets('should display list when data is loaded', (tester) async {
      when(getPopularTv.execute()).thenAnswer((_) async => Right(testTvList));

      await tester.pumpWidget(makeWidget(TvCategory.popular));
      await tester.pump();

      expect(find.byType(ListView), findsOneWidget);
      expect(find.text(testTv.name), findsOneWidget);
    });

    testWidgets('should display error message when error', (tester) async {
      when(getPopularTv.execute())
          .thenAnswer((_) async => const Left(ServerFailure('Error message')));

      await tester.pumpWidget(makeWidget(TvCategory.popular));
      await tester.pump();

      expect(find.byKey(const Key('error_message')), findsOneWidget);
      expect(find.text('Error message'), findsOneWidget);
    });
  });

  group('top rated', () {
    testWidgets('should fetch data and display list', (tester) async {
      when(getTopRatedTv.execute()).thenAnswer((_) async => Right(testTvList));

      await tester.pumpWidget(makeWidget(TvCategory.topRated));
      await tester.pump();

      verify(getTopRatedTv.execute()).called(1);
      expect(find.byType(TvCard), findsOneWidget);
    });
  });
}
