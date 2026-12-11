import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_05_buttons_text_animations/main.dart';

void main() {
  testWidgets('Button gallery updates state and toggles implicit animations',
      (tester) async {
    await tester.pumpWidget(const ButtonsTextAnimationsApp());

    expect(find.text('Last pressed: None yet'), findsOneWidget);

    await tester.tap(find.text('Outlined'));
    await tester.pump();
    expect(find.text('Last pressed: OutlinedButton'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pump();
    expect(find.text('Last pressed: IconButton'), findsOneWidget);

    await tester.tap(find.text('Fade Out'));
    await tester.pumpAndSettle();
    expect(find.text('Fade In'), findsOneWidget);
  });
}
