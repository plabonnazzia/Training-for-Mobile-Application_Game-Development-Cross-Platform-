import 'package:flutter_test/flutter_test.dart';

import 'package:day_11_listview_builder_inkwell/main.dart';

void main() {
  testWidgets('ListView.builder renders cards and InkWell tap updates selection',
      (tester) async {
    await tester.pumpWidget(const ListViewBuilderInkWellApp());

    expect(find.text('Tap any card to see ripple feedback'), findsOneWidget);
    expect(find.text('Module Lesson #1'), findsOneWidget);

    await tester.tap(find.text('Module Lesson #1'));
    await tester.pump();

    expect(find.text('Selected: Module Lesson #1'), findsOneWidget);
    expect(find.text('Opened Module Lesson #1'), findsOneWidget);
  });
}
