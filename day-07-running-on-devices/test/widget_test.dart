import 'package:flutter_test/flutter_test.dart';

import 'package:day_07_running_on_devices/main.dart';

void main() {
  testWidgets('PlatformInfoScreen renders target platform and guarded OS info',
      (tester) async {
    await tester.pumpWidget(const PlatformInfoApp());

    expect(find.text('Device & Platform Inspector'), findsOneWidget);
    expect(find.text('defaultTargetPlatform'), findsOneWidget);
    expect(find.text('Guarded OS Info'), findsOneWidget);
  });
}
