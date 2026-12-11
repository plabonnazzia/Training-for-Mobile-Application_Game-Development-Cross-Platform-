import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:day_09_containers_images_icons/main.dart';

void main() {
  testWidgets('Profile card renders asset badge, icons, and network fallback',
      (tester) async {
    await tester.pumpWidget(const ContainersImagesIconsApp());
    await tester.pump();

    expect(find.text('Profile Card'), findsOneWidget);
    expect(find.text('Tanvir Ahmed'), findsOneWidget);
    expect(find.byIcon(Icons.verified), findsOneWidget);
    expect(find.byType(Image), findsNWidgets(2));
  });
}
