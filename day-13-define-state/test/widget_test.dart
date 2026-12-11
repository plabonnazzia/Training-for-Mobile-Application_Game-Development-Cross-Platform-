import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_13_define_state/main.dart';

void main() {
  testWidgets('Heart button toggles boolean state between unliked and liked',
      (tester) async {
    await tester.pumpWidget(const DefineStateApp());

    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.text('Tap the heart to like'), findsOneWidget);

    await tester.tap(find.byType(IconButton));
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.text('Liked!'), findsOneWidget);
  });
}
