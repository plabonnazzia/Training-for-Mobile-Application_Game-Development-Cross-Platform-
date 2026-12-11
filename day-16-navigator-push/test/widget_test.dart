import 'package:flutter_test/flutter_test.dart';

import 'package:day_16_navigator_push/main.dart';

void main() {
  testWidgets('Navigator.push opens SecondScreen with passed argument',
      (tester) async {
    await tester.pumpWidget(const NavigatorPushApp());

    expect(find.text('First Screen'), findsOneWidget);
    await tester.tap(find.text('Go to Second Screen'));
    await tester.pumpAndSettle();

    expect(find.text('Second Screen'), findsOneWidget);
    expect(find.text('Pushed route: MaterialPageRoute Push'), findsOneWidget);
  });
}
