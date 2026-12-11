import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_36_gridview_hero/main.dart';

void main() {
  testWidgets('GridView renders items and Hero navigates to detail screen',
      (tester) async {
    await tester.pumpWidget(const GridViewHeroApp());

    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('Sundarbans'), findsOneWidget);

    await tester.tap(find.text('Sundarbans'));
    await tester.pumpAndSettle();

    expect(find.text('Mangrove forest delta'), findsOneWidget);
    expect(find.byType(Hero), findsOneWidget);
  });
}
