import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:ditonton/presentation/widgets/tv_poster_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_tv_objects.dart';

void main() {
  Widget makeTestableWidget(Widget body) {
    return MaterialApp(
      home: Scaffold(body: body),
      onGenerateRoute: (settings) => MaterialPageRoute(
        builder: (_) => Text('route ${settings.name} ${settings.arguments}'),
      ),
    );
  }

  final detailRoute = 'route ${TvDetailPage.routeName} ${testTv.id}';

  testWidgets('tv card should open tv detail when tapped', (tester) async {
    await tester.pumpWidget(makeTestableWidget(TvCard(testTv)));
    await tester.tap(find.byType(TvCard));
    await tester.pumpAndSettle();

    expect(find.text(detailRoute), findsOneWidget);
  });

  testWidgets('poster list should push tv detail when tapped', (tester) async {
    await tester.pumpWidget(makeTestableWidget(TvPosterList(testTvList)));
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    expect(find.text(detailRoute), findsOneWidget);
    expect(find.byType(TvPosterList, skipOffstage: false), findsOneWidget);
  });

  testWidgets('poster list should replace the route when asked', (
    tester,
  ) async {
    await tester.pumpWidget(
      makeTestableWidget(TvPosterList(testTvList, replaceRoute: true)),
    );
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    expect(find.text(detailRoute), findsOneWidget);
    expect(find.byType(TvPosterList, skipOffstage: false), findsNothing);
  });
}
