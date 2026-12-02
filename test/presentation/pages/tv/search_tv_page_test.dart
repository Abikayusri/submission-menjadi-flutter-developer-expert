import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/pages/search_tv_page.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/provider_test_helper.dart';
import '../../../helpers/test_helper.mocks.dart';

void main() {
  const query = 'game of thrones';
  late MockSearchTv searchTv;

  setUp(() {
    searchTv = MockSearchTv();
  });

  Future<void> pumpAndSearch(WidgetTester tester) async {
    await tester.pumpWidget(
      makeTestableWidget(
        const SearchTvPage(),
        overrides: [searchTvProvider.overrideWithValue(searchTv)],
      ),
    );
    await tester.enterText(find.byType(TextField), query);
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
  }

  testWidgets('should search tv and show progress bar while loading', (
    tester,
  ) async {
    when(searchTv.execute(query)).thenAnswer((_) => pending());

    await pumpAndSearch(tester);

    verify(searchTv.execute(query)).called(1);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display result when data is loaded', (tester) async {
    when(searchTv.execute(query)).thenAnswer((_) async => Right(testTvList));

    await pumpAndSearch(tester);
    await tester.pump();

    expect(find.byType(TvCard), findsOneWidget);
  });

  testWidgets('should display empty text when result is empty', (tester) async {
    when(searchTv.execute(query)).thenAnswer((_) async => const Right(<Tv>[]));

    await pumpAndSearch(tester);
    await tester.pump();

    expect(find.text('No TV series found'), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(searchTv.execute(query))
        .thenAnswer((_) async => const Left(ServerFailure('Error message')));

    await pumpAndSearch(tester);
    await tester.pump();

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });
}
