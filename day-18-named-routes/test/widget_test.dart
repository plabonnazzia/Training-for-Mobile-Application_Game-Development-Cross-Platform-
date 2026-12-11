import 'package:flutter_test/flutter_test.dart';

import 'package:day_18_named_routes/main.dart';

void main() {
  testWidgets('Named routes navigate across all three screens', (tester) async {
    await tester.pumpWidget(const NamedRoutesApp());

    expect(find.text('Home (/)'), findsOneWidget);

    await tester.tap(find.text('Open Catalog (/catalog)'));
    await tester.pumpAndSettle();
    expect(find.text('Catalog (/catalog)'), findsOneWidget);

    await tester.tap(find.text('Go to Settings (/settings)'));
    await tester.pumpAndSettle();
    expect(find.text('Settings (/settings)'), findsOneWidget);

    await tester.tap(find.text('Return to Home'));
    await tester.pumpAndSettle();
    expect(find.text('Home (/)'), findsOneWidget);
  });
}
