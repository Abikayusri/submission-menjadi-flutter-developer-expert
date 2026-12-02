import 'package:ditonton/presentation/pages/about_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('should close the page when back is tapped', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.pushNamed(context, AboutPage.routeName),
            child: const Text('open'),
          ),
        ),
        routes: {AboutPage.routeName: (_) => AboutPage()},
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(AboutPage), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.byType(AboutPage), findsNothing);
  });
}
