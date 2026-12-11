# Hisab Khata (`apps/04-hisab-khata`) — Personal Ledger Capstone (C4)

> **Origin:** Personal portfolio extension (not in the 50-day source outline) extending Days 12–26 (stateful widgets, forms, adaptive layout, MediaQuery, custom font) and Days 39–42 (Provider state management, validation, CRUD).

---

## Purpose
Hisab Khata ("Account Book") is an offline-first BDT (`৳`) daily income & expense tracker featuring `shared_preferences` persistence, a `CustomPaint` 7-day bar chart, `en`/`bn` bilingual UI, and Light/Dark themes.

## Features
- **Daily Ledger & Filtering**: Tracks income and expenses with net balance summary, category tags, and `All` / `Income` / `Expense` `ChoiceChip` filters.
- **Swipe Delete + Undo**: `Dismissible` entries with `SnackBar` undo recovery.
- **Validated Entry Form**: `AddTransactionScreen` validates titles, positive BDT amounts, category dropdown, income/expense toggle, and date picker.
- **CustomPaint 7-Day Bar Chart**: `SummaryScreen` renders `WeeklyBarChart` (`CustomPaint`) comparing daily income vs expense bars plus a category breakdown.
- **Bilingual (`en` / `bn`) & Dark Mode**: Persists locale and `ThemeMode` in `shared_preferences`, bundled with official Hind Siliguri OFL typography.

## Days Extended
- Extends concepts from `day-12`..`day-26` and `day-39`..`day-42`.

## How To Run
```bash
cd apps/04-hisab-khata
flutter pub get
flutter gen-l10n
flutter analyze --no-pub
flutter test --no-pub -j 1
flutter run
```

## Architecture
- `lib/models/ledger_entry.dart`: `LedgerEntry` + `DailyLedgerSummary` value models with JSON serialization.
- `lib/providers/ledger_provider.dart`: `ChangeNotifier` managing entries, 7-day aggregation, category totals, locale, dark mode, and `shared_preferences` persistence.
- `lib/widgets/weekly_bar_chart.dart`: `CustomPaint` + `WeeklyChartPainter` rendering daily income/expense bars.
- `lib/screens/`: `HomeScreen`, `AddTransactionScreen`, `SummaryScreen`.

## Limitations
- Stores ledger JSON inside `shared_preferences`, which is suited for lightweight personal demos rather than large multi-year ledgers (SQLite/Drift would be used at scale).

## Screenshots
See [`../../screenshots/README.md`](../../screenshots/README.md) (`c4-home.png`, `c4-add-transaction.png`, `c4-summary-chart.png`).
