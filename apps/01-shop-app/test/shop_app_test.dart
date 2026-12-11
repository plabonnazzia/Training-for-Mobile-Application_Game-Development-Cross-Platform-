import 'package:flutter_test/flutter_test.dart';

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
}
