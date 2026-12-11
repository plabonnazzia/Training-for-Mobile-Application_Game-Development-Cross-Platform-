import 'package:flutter_test/flutter_test.dart';

import 'package:day_12_stateless_stateful/main.dart';

void main() {
  testWidgets('Side-by-side Stateless and Stateful cards update independently',
      (tester) async {
    await tester.pumpWidget(const StatelessVsStatefulApp());

    expect(find.text('Fixed prop count: 0'), findsOneWidget);
    expect(find.text('Mutable state count: 0'), findsOneWidget);

    await tester.tap(find.text('Increment'));
    await tester.pump();

    expect(find.text('Fixed prop count: 0'), findsOneWidget);
    expect(find.text('Mutable state count: 1'), findsOneWidget);
  });
}
