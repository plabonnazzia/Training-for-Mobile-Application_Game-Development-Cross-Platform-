import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_25_orientation_landscape/main.dart';

void main() {
  testWidgets('Switches layout between portrait Column and landscape Row',
      (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const OrientationLandscapeApp());
    expect(find.text('Current Orientation: portrait'), findsOneWidget);

    tester.view.physicalSize = const Size(800, 400);
    await tester.pumpAndSettle();
    expect(find.text('Current Orientation: landscape'), findsOneWidget);
  });
}
