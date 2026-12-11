import 'package:flutter_test/flutter_test.dart';

import 'package:day_22_themedata/main.dart';

void main() {
  testWidgets('Theme switcher changes between Light, Dark, and Custom themes',
      (tester) async {
    await tester.pumpWidget(const ThemeDataDemoApp());

    expect(find.text('Active preset: light'), findsOneWidget);
    expect(find.text('Brightness: light'), findsOneWidget);

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(find.text('Active preset: dark'), findsOneWidget);
    expect(find.text('Brightness: dark'), findsOneWidget);

    await tester.tap(find.text('Custom'));
    await tester.pumpAndSettle();
    expect(find.text('Active preset: emeraldCustom'), findsOneWidget);
  });
}
