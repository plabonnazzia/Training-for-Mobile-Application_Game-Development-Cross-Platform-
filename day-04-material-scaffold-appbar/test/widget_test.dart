import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_04_material_scaffold_appbar/main.dart';

void main() {
  testWidgets('Profile screen renders AppBar actions and updates via FAB',
      (tester) async {
    await tester.pumpWidget(const ProfileScaffoldApp());

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Nadia Rahman'), findsOneWidget);
    expect(find.text('Available for Flutter pairing'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.notifications_active));
    await tester.pump();
    expect(find.byIcon(Icons.notifications_off), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    expect(find.text('Updated status at Day 04'), findsOneWidget);
  });
}
