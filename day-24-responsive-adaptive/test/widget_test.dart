import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_24_responsive_adaptive/main.dart';

void main() {
  testWidgets('LayoutBuilder adapts column count across narrow and wide sizes',
      (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ResponsiveAdaptiveApp());
    expect(find.textContaining('Mobile (<540px) (1 cols)'), findsOneWidget);

    tester.view.physicalSize = const Size(900, 800);
    await tester.pumpAndSettle();
    expect(find.textContaining('Desktop (>=840px) (3 cols)'), findsOneWidget);
  });
}
