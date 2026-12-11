import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:dokan_shop_app/main.dart';
import 'package:dokan_shop_app/utils/currency_formatter.dart';

void main() {
  test('CurrencyFormatter formats BDT with Taka symbol', () {
    expect(CurrencyFormatter.formatBdt(1250), '৳1,250');
    expect(CurrencyFormatter.formatBdt(45.5), '৳45.50');
  });

  testWidgets('ProductsOverviewScreen displays grid and opens product detail',
      (tester) async {
    await tester.pumpWidget(const DokanApp());

    expect(find.text('Dokan'), findsOneWidget);
    expect(find.text('Jamdani Tote Bag'), findsOneWidget);

    await tester.tap(find.text('Jamdani Tote Bag'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Handwoven cotton tote inspired by traditional Jamdani motifs.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Favorite toggle via Consumer updates favorites filter',
      (tester) async {
    await tester.pumpWidget(const DokanApp());

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Only Favorites'));
    await tester.pumpAndSettle();

    expect(find.text('Jamdani Tote Bag'), findsOneWidget);
    expect(find.text('Terracotta Tea Mug'), findsNothing);
  });
}
