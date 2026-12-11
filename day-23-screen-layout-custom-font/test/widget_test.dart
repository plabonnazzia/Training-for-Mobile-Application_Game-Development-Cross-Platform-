import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_23_screen_layout_custom_font/main.dart';

void main() {
  testWidgets('CustomFontScreen applies HindSiliguri font family in theme',
      (tester) async {
    await tester.pumpWidget(const CustomFontLayoutApp());

    expect(find.text('Hind Siliguri Typography'), findsOneWidget);
    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme?.textTheme.bodyMedium?.fontFamily, 'HindSiliguri');
  });
}
