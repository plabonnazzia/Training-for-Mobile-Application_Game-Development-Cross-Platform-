import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_21_navigator_return_values/main.dart';

void main() {
  testWidgets('Caller awaits result returned from pushed picker screen',
      (tester) async {
    await tester.pumpWidget(const NavigatorReturnValuesApp());

    expect(find.text('Selected city: None selected'), findsOneWidget);

    await tester.tap(find.text('Pick City'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Chattogram'));
    await tester.pumpAndSettle();
    expect(find.text('Selected city: Chattogram'), findsOneWidget);

    await tester.tap(find.text('Pick City'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Rajshahi');
    await tester.tap(find.text('Return Custom City'));
    await tester.pumpAndSettle();
    expect(find.text('Selected city: Rajshahi'), findsOneWidget);
  });
}
