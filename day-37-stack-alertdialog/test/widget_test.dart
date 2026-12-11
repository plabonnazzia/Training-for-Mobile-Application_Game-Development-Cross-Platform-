import 'package:flutter_test/flutter_test.dart';

import 'package:day_37_stack_alertdialog/main.dart';

void main() {
  testWidgets('Stack badge and two-button AlertDialog update card status',
      (tester) async {
    await tester.pumpWidget(const StackAlertDialogApp());

    expect(find.text('Featured'), findsOneWidget);

    await tester.tap(find.text('Archive Card'));
    await tester.pumpAndSettle();

    expect(find.text('Archive item?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Featured'), findsOneWidget);

    await tester.tap(find.text('Archive Card'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.text('Archived'), findsOneWidget);
  });
}
