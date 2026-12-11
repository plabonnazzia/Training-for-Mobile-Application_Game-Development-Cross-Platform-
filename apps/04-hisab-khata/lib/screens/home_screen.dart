import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/ledger_entry.dart';
import '../providers/ledger_provider.dart';
import '../utils/bdt_formatter.dart';
import 'add_transaction_screen.dart';
import 'summary_screen.dart';

enum LedgerFilter { all, income, expense }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  LedgerFilter _filter = LedgerFilter.all;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ledger = context.watch<LedgerProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final dateFmt = DateFormat('dd MMM yyyy');

    final visibleEntries = ledger.entries.where((entry) {
      if (_filter == LedgerFilter.income) return entry.type == LedgerType.income;
      if (_filter == LedgerFilter.expense) {
        return entry.type == LedgerType.expense;
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          Semantics(
            label: 'Open 7-day summary chart',
            button: true,
            child: IconButton(
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              tooltip: l10n.summaryTitle,
              icon: const Icon(Icons.bar_chart_rounded),
              onPressed: () {
                Navigator.of(context).pushNamed(SummaryScreen.routeName);
              },
            ),
          ),
          Semantics(
            label: 'Switch language',
            button: true,
            child: IconButton(
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              tooltip: 'Switch language',
              icon: const Icon(Icons.translate_outlined),
              onPressed: () {
                ledger.toggleLocale();
              },
            ),
          ),
          Semantics(
            label: 'Toggle dark mode',
            button: true,
            child: IconButton(
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              tooltip: 'Toggle dark mode',
              icon: Icon(
                ledger.isDarkMode
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
              ),
              onPressed: () {
                ledger.toggleDarkMode();
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Semantics(
        label: l10n.addEntry,
        button: true,
        child: FloatingActionButton.extended(
          onPressed: () {
            Navigator.of(context).pushNamed(AddTransactionScreen.routeName);
          },
          icon: const Icon(Icons.add),
          label: Text(l10n.addEntry),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              Card(
                margin: const EdgeInsets.all(14),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.netBalance,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        BdtFormatter.format(ledger.netBalance),
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${l10n.income}: ${BdtFormatter.format(ledger.totalIncome)}',
                              style: TextStyle(color: colorScheme.primary),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              '${l10n.expense}: ${BdtFormatter.format(ledger.totalExpense)}',
                              textAlign: TextAlign.end,
                              style: TextStyle(color: colorScheme.error),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [
                    ChoiceChip(
                      label: Text(l10n.allFilter),
                      selected: _filter == LedgerFilter.all,
                      onSelected: (_) =>
                          setState(() => _filter = LedgerFilter.all),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text(l10n.income),
                      selected: _filter == LedgerFilter.income,
                      onSelected: (_) =>
                          setState(() => _filter = LedgerFilter.income),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text(l10n.expense),
                      selected: _filter == LedgerFilter.expense,
                      onSelected: (_) =>
                          setState(() => _filter = LedgerFilter.expense),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: visibleEntries.isEmpty
                    ? Center(child: Text(l10n.noEntries))
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 84),
                        itemCount: visibleEntries.length,
                        itemBuilder: (_, index) {
                          final item = visibleEntries[index];
                          final isIncome = item.type == LedgerType.income;
                          return Dismissible(
                            key: ValueKey(item.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              padding: const EdgeInsets.only(right: 16),
                              alignment: Alignment.centerRight,
                              color: colorScheme.errorContainer,
                              child: Icon(
                                Icons.delete_outline,
                                color: colorScheme.onErrorContainer,
                              ),
                            ),
                            onDismissed: (_) async {
                              final messenger = ScaffoldMessenger.of(context);
                              final removed = await ledger.deleteEntry(item.id);
                              if (removed == null) return;
                              messenger
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text('Removed ${removed.title}'),
                                    action: SnackBarAction(
                                      label: 'UNDO',
                                      onPressed: () {
                                        ledger.restoreEntry(removed);
                                      },
                                    ),
                                  ),
                                );
                            },
                            child: Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: isIncome
                                      ? colorScheme.primaryContainer
                                      : colorScheme.errorContainer,
                                  child: Icon(
                                    isIncome
                                        ? Icons.arrow_downward
                                        : Icons.arrow_upward,
                                    color: isIncome
                                        ? colorScheme.onPrimaryContainer
                                        : colorScheme.onErrorContainer,
                                  ),
                                ),
                                title: Text(item.title),
                                subtitle: Text(
                                  '${item.category} · ${dateFmt.format(item.date)}',
                                ),
                                trailing: Text(
                                  '${isIncome ? '+' : '-'}${BdtFormatter.format(item.amount)}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isIncome
                                        ? colorScheme.primary
                                        : colorScheme.error,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
