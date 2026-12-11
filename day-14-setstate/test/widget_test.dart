import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_14_setstate/main.dart';

void main() {
  testWidgets('Stepper updates quantity within bounds and cycles color',
      (tester) async {
    await tester.pumpWidget(const SetStateDemoApp());

    expect(find.text('Quantity: 1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_circle_outline));
    await tester.pump();
    expect(find.text('Quantity: 2'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove_circle_outline));
    await tester.pump();
    expect(find.text('Quantity: 1'), findsOneWidget);

    // Tapping decrement at 1 does nothing (disabled).
    await tester.tap(find.byIcon(Icons.remove_circle_outline));
    await tester.pump();
    expect(find.text('Quantity: 1'), findsOneWidget);

    await tester.tap(find.text('Switch Color'));
    await tester.pumpAndSettle();
    expect(find.text('x1'), findsOneWidget);
  });
}
