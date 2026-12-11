import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_10_row_column_listview/main.dart';

void main() {
  testWidgets('Contacts screen displays header row and ListTile contacts',
      (tester) async {
    await tester.pumpWidget(const ContactsListApp());

    expect(find.text('Team Contacts'), findsOneWidget);
    expect(find.text('4 Team Members'), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(4));
    expect(find.text('Amina Karim'), findsOneWidget);
  });
}
