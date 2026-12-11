import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hisab_khata/main.dart';
import 'package:hisab_khata/models/ledger_entry.dart';
import 'package:hisab_khata/providers/ledger_provider.dart';
import 'package:hisab_khata/utils/bdt_formatter.dart';
import 'package:hisab_khata/widgets/weekly_bar_chart.dart';

void main() {
  group('Ledger unit tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('BdtFormatter formats positive, negative, and decimal BDT', () {
      expect(BdtFormatter.format(4500), '৳4,500');
      expect(BdtFormatter.format(-250), '-৳250');
      expect(BdtFormatter.format(99.5), '৳99.50');
    });

    test('LedgerEntry JSON serialization roundtrip preserves fields', () {
      final entry = LedgerEntry(
        id: 'e1',
        title: 'Chattogram Tea',
        amount: 120,
        type: LedgerType.expense,
        category: 'Food',
        date: DateTime(2026, 12, 11),
      );
      final parsed = LedgerEntry.fromJson(entry.toJson());
      expect(parsed.id, 'e1');
      expect(parsed.title, 'Chattogram Tea');
      expect(parsed.amount, 120);
      expect(parsed.type, LedgerType.expense);
    });

    test('LedgerProvider computes income, expense, and net balance', () {
      final provider = LedgerProvider(clockNow: DateTime(2026, 12, 11));
      expect(provider.totalIncome, 6500);
      expect(provider.totalExpense, 1469);
      expect(provider.netBalance, 5031);
    });

    test('LedgerProvider aggregates 7-day summaries accurately', () {
      final anchor = DateTime(2026, 12, 11);
      final provider = LedgerProvider(clockNow: anchor);
      final week = provider.lastSevenDays(referenceDate: anchor);
      expect(week.length, 7);
      expect(week.last.income, 4500);
      expect(week.last.expense, 850);
    });

    test('LedgerProvider persists entries, dark mode, and locale', () async {
      final provider = LedgerProvider(
        initialEntries: [],
        clockNow: DateTime(2026, 12, 11),
      );
      await provider.addEntry(
        LedgerEntry(
          id: 't1',
          title: 'Book',
          amount: 350,
          type: LedgerType.expense,
          category: 'Other',
          date: DateTime(2026, 12, 11),
        ),
      );
      await provider.toggleDarkMode();
      await provider.toggleLocale();

      final restored = LedgerProvider(clockNow: DateTime(2026, 12, 11));
      await restored.loadFromStorage();
      expect(restored.entries.length, 1);
      expect(restored.entries.first.title, 'Book');
      expect(restored.isDarkMode, isTrue);
      expect(restored.isBangla, isTrue);
    });

    test('LedgerProvider deleteEntry and restoreEntry manage list state',
        () async {
      final provider = LedgerProvider(clockNow: DateTime(2026, 12, 11));
      final initialLen = provider.entries.length;
      final removed = await provider.deleteEntry('h2');
      expect(removed?.title, 'Chattogram Metro Groceries');
      expect(provider.entries.length, initialLen - 1);

      await provider.restoreEntry(removed!);
      expect(provider.entries.length, initialLen);
    });
  });

  group('Hisab Khata widget tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('HomeScreen displays balance summary and filters entries',
        (tester) async {
      await tester.pumpWidget(const HisabKhataApp(loadSavedOnStart: false));
      await tester.pumpAndSettle();

      expect(find.text('Hisab Khata'), findsOneWidget);
      expect(find.text('৳5,031'), findsOneWidget);
      expect(find.text('Freelance UI Sprint'), findsOneWidget);

      await tester.tap(find.text('Expense').first);
      await tester.pumpAndSettle();
      expect(find.text('Freelance UI Sprint'), findsNothing);
      expect(find.text('Chattogram Metro Groceries'), findsOneWidget);
    });

    testWidgets('AddTransactionScreen validates and saves a new entry',
        (tester) async {
      await tester.pumpWidget(const HisabKhataApp(loadSavedOnStart: false));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add Transaction'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save Entry'));
      await tester.pump();
      expect(find.text('Please enter a title.'), findsOneWidget);
      expect(find.text('Enter an amount greater than 0.'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).at(0), 'Lunch');
      await tester.enterText(find.byType(TextFormField).at(1), '180');
      await tester.tap(find.text('Save Entry'));
      await tester.pumpAndSettle();

      expect(find.text('Lunch'), findsOneWidget);
    });

    testWidgets('SummaryScreen renders CustomPaint 7-day bar chart',
        (tester) async {
      await tester.pumpWidget(const HisabKhataApp(loadSavedOnStart: false));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.bar_chart_rounded));
      await tester.pumpAndSettle();

      expect(find.text('7-Day Summary'), findsOneWidget);
      expect(find.byType(WeeklyBarChart), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (w) => w is CustomPaint && w.painter is WeeklyChartPainter,
        ),
        findsOneWidget,
      );
    });

    testWidgets('AppBar toggles Bangla (bn) localization and Dark Mode',
        (tester) async {
      await tester.pumpWidget(const HisabKhataApp(loadSavedOnStart: false));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.translate_outlined));
      await tester.pumpAndSettle();
      expect(find.text('হিসাব খাতা'), findsOneWidget);
      expect(find.text('নিট ব্যালেন্স'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.dark_mode_outlined));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);
    });

    testWidgets('Swiping an entry deletes it and shows UNDO SnackBar',
        (tester) async {
      await tester.pumpWidget(const HisabKhataApp(loadSavedOnStart: false));
      await tester.pumpAndSettle();

      await tester.drag(
        find.text('Freelance UI Sprint'),
        const Offset(-500, 0),
      );
      await tester.pumpAndSettle();

      expect(find.text('Removed Freelance UI Sprint'), findsOneWidget);
      expect(find.text('UNDO'), findsOneWidget);
    });
  });
}
