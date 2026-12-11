import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ThemeDataDemoApp());
}

enum AppThemePreset { light, dark, emeraldCustom }

class ThemeDataDemoApp extends StatefulWidget {
  const ThemeDataDemoApp({super.key});

  @override
  State<ThemeDataDemoApp> createState() => _ThemeDataDemoAppState();
}

class _ThemeDataDemoAppState extends State<ThemeDataDemoApp> {
  AppThemePreset _preset = AppThemePreset.light;

  ThemeData _buildTheme() {
    switch (_preset) {
      case AppThemePreset.light:
        return ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.indigo,
            brightness: Brightness.light,
          ),
        );
      case AppThemePreset.dark:
        return ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.indigo,
            brightness: Brightness.dark,
          ),
        );
      case AppThemePreset.emeraldCustom:
        return ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF006A4E),
            brightness: Brightness.light,
          ),
          cardTheme: CardThemeData(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 22: ThemeData',
      theme: _buildTheme(),
      home: ThemeSwitcherScreen(
        preset: _preset,
        onSelect: (next) => setState(() => _preset = next),
      ),
    );
  }
}

class ThemeSwitcherScreen extends StatelessWidget {
  const ThemeSwitcherScreen({
    super.key,
    required this.preset,
    required this.onSelect,
  });

  final AppThemePreset preset;
  final ValueChanged<AppThemePreset> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('ThemeData Switcher')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Active preset: ${preset.name}',
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Brightness: ${theme.brightness.name}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    SegmentedButton<AppThemePreset>(
                      segments: const [
                        ButtonSegment(
                          value: AppThemePreset.light,
                          label: Text('Light'),
                        ),
                        ButtonSegment(
                          value: AppThemePreset.dark,
                          label: Text('Dark'),
                        ),
                        ButtonSegment(
                          value: AppThemePreset.emeraldCustom,
                          label: Text('Custom'),
                        ),
                      ],
                      selected: {preset},
                      onSelectionChanged: (selection) {
                        onSelect(selection.first);
                      },
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () {},
                      child: const Text('Sample FilledButton'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
