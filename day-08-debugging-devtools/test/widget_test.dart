import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_08_debugging_devtools/buggy/buggy_examples.dart';
import 'package:day_08_debugging_devtools/fixed/fixed_examples.dart';
import 'package:day_08_debugging_devtools/main.dart';

void main() {
  testWidgets('Fixed examples avoid overflow, null crash, and extra rebuilds',
      (tester) async {
    int fixedStaticBuilds = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              const FixedOverflowRow(),
              const FixedNullGreeting(),
              FixedScopedRebuildCounter(
                onStaticPanelBuilt: () => fixedStaticBuilds++,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Hello, Guest'), findsOneWidget);
    expect(fixedStaticBuilds, 1);

    await tester.tap(find.text('Increment (0)'));
    await tester.pump();
    expect(find.text('Increment (1)'), findsOneWidget);
    expect(fixedStaticBuilds, 1);
  });

  testWidgets('Buggy counter triggers needless static panel rebuilds',
      (tester) async {
    int buggyStaticBuilds = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BuggyNeedlessRebuildCounter(
            onStaticPanelBuilt: () => buggyStaticBuilds++,
          ),
        ),
      ),
    );

    expect(buggyStaticBuilds, 1);
    await tester.tap(find.text('Increment (0)'));
    await tester.pump();
    expect(buggyStaticBuilds, 2);
  });

  testWidgets('DebuggingHomeScreen renders cleanly', (tester) async {
    await tester.pumpWidget(const DebuggingDemoApp());
    expect(find.text('Debugging & Fixed Examples'), findsOneWidget);
    expect(find.text('Hello, Guest'), findsOneWidget);
  });
}
