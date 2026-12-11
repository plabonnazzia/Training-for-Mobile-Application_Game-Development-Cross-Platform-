import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_20_textfield_changes/main.dart';

void main() {
  testWidgets('onChanged and TextEditingController update live preview and clear',
      (tester) async {
    await tester.pumpWidget(const TextFieldChangesApp());

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Rafi');
    await tester.enterText(fields.at(1), 'Dart dev');
    await tester.pump();

    expect(find.text('Name: Rafi'), findsOneWidget);
    expect(find.text('Bio (8 chars): Dart dev'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.clear));
    await tester.pump();

    expect(find.text('Bio (0 chars): (empty)'), findsOneWidget);
  });
}
