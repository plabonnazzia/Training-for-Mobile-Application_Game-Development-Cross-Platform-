import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:day_03_widget_tree_build/main.dart';

void main() {
  testWidgets('const child skips rebuilds while non-const child rebuilds',
      (tester) async {
    await tester.pumpWidget(const WidgetTreeApp());

    expect(find.text('Counter: 0 (parent builds: 1)'), findsOneWidget);
    expect(find.text('const child build() count: 1'), findsOneWidget);
    expect(
      find.text('Non-const child build() count: 1 (sees 0)'),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Counter: 1 (parent builds: 2)'), findsOneWidget);
    expect(find.text('const child build() count: 1'), findsOneWidget);
    expect(
      find.text('Non-const child build() count: 2 (sees 1)'),
      findsOneWidget,
    );
  });
}
