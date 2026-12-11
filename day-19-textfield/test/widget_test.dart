import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_19_textfield/main.dart';

void main() {
  testWidgets('SimpleInputUiScreen renders decorated TextFields',
      (tester) async {
    await tester.pumpWidget(const TextFieldUiApp());

    expect(find.byType(TextField), findsNWidgets(3));
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
  });
}
