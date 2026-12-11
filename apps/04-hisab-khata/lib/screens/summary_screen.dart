import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/generated/app_localizations.dart';
import '../providers/ledger_provider.dart';
import '../utils/bdt_formatter.dart';
import '../widgets/weekly_bar_chart.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  static const String routeName = '/summary';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ledger = context.watch<LedgerProvider>();
    final sevenDays = ledger.lastSevenDays();
    final categories = ledger.expenseByCategory();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.summaryTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              WeeklyBarChart(summaries: sevenDays),
              const SizedBox(height: 20),
              Text(
                l10n.categoryBreakdown,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (categories.isEmpty)
                const Text('No expense categories yet.')
              else
                for (final entry in categories.entries)
                  Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      leading: const Icon(Icons.category_outlined),
                      title: Text(entry.key),
                      trailing: Text(
                        BdtFormatter.format(entry.value),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
