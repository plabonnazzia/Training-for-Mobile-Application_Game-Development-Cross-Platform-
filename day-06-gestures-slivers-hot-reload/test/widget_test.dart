import 'package:flutter_test/flutter_test.dart';

import 'package:day_06_gestures_slivers_hot_reload/main.dart';

void main() {
  testWidgets(
      'Splash completes to Slivers & Gestures playground and handles gestures',
      (tester) async {
    await tester.pumpWidget(const Day06App());
    expect(find.text('Day 06 Playground'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('Slivers & Gestures'), findsOneWidget);

    await tester.tap(find.text('Try tap, double tap, long press, or drag'));
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('Single tap detected'), findsOneWidget);

    await tester.tap(find.text('View Default Counter App (UI Only)'));
    await tester.pumpAndSettle();
    expect(find.text('0'), findsOneWidget);
  });
}
