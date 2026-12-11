import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_26_mediaquery_adaptive_widgets/main.dart';

void main() {
  testWidgets('MediaQuery panel, Switch.adaptive, and adaptive dialog work',
      (tester) async {
    await tester.pumpWidget(const MediaQueryAdaptiveApp());

    expect(find.text('MediaQuery Metrics'), findsOneWidget);
    expect(find.byType(Switch), findsOneWidget);

    await tester.tap(find.text('Show Adaptive Dialog'));
    await tester.pumpAndSettle();
    expect(find.text('Adaptive Dialog'), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Adaptive Dialog'), findsNothing);
  });

  testWidgets('AdaptiveActionButton renders Cupertino on iOS override',
      (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    await tester.pumpWidget(const MediaQueryAdaptiveApp());
    await tester.tap(find.text('Show Adaptive Dialog'));
    await tester.pumpAndSettle();

    expect(
      find.text('Rendered with CupertinoAlertDialog for Apple platforms.'),
      findsOneWidget,
    );
  });
}
