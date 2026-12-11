import 'package:flutter_test/flutter_test.dart';

import 'package:day_17_navigator_pop/main.dart';

void main() {
  testWidgets('Detail screen intercepts back navigation and pops on confirm',
      (tester) async {
    await tester.pumpWidget(const NavigatorPopApp());

    await tester.tap(find.text('Open Protected Detail'));
    await tester.pumpAndSettle();
    expect(find.text('Protected Detail'), findsOneWidget);

    await tester.tap(find.text('Go Back (pop)'));
    await tester.pumpAndSettle();
    expect(find.text('Discard changes?'), findsOneWidget);

    await tester.tap(find.text('Stay'));
    await tester.pumpAndSettle();
    expect(find.text('Protected Detail'), findsOneWidget);

    await tester.tap(find.text('Go Back (pop)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Leave'));
    await tester.pumpAndSettle();
    expect(find.text('Home Screen'), findsOneWidget);
  });
}
