import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'l10n/generated/app_localizations.dart';
import 'providers/ledger_provider.dart';
import 'screens/add_transaction_screen.dart';
import 'screens/home_screen.dart';
import 'screens/summary_screen.dart';

void main() {
  runApp(const HisabKhataApp());
}

class HisabKhataApp extends StatelessWidget {
  const HisabKhataApp({
    super.key,
    this.loadSavedOnStart = true,
  });

  final bool loadSavedOnStart;

  ThemeData _buildTheme(Brightness brightness) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF1565C0),
        brightness: brightness,
      ),
      fontFamily: 'HindSiliguri',
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LedgerProvider>(
      create: (_) {
        final provider = LedgerProvider();
        if (loadSavedOnStart) {
          provider.loadFromStorage();
        }
        return provider;
      },
      child: Consumer<LedgerProvider>(
        builder: (_, ledger, _) => MaterialApp(
          onGenerateTitle: (ctx) => AppLocalizations.of(ctx)!.appTitle,
          theme: _buildTheme(Brightness.light),
          darkTheme: _buildTheme(Brightness.dark),
          themeMode: ledger.themeMode,
          locale: ledger.locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en'),
            Locale('bn'),
          ],
          home: const HomeScreen(),
          routes: {
            AddTransactionScreen.routeName: (_) =>
                const AddTransactionScreen(),
            SummaryScreen.routeName: (_) => const SummaryScreen(),
          },
        ),
      ),
    );
  }
}
