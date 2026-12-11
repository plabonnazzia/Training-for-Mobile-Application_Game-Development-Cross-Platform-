import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const NamedRoutesApp());
}

class NamedRoutesApp extends StatelessWidget {
  const NamedRoutesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 18: Named Routes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      initialRoute: HomeRouteScreen.routeName,
      routes: {
        HomeRouteScreen.routeName: (_) => const HomeRouteScreen(),
        CatalogRouteScreen.routeName: (_) => const CatalogRouteScreen(),
        SettingsRouteScreen.routeName: (_) => const SettingsRouteScreen(),
      },
    );
  }
}

class HomeRouteScreen extends StatelessWidget {
  const HomeRouteScreen({super.key});

  static const String routeName = '/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home (/)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () =>
                  Navigator.of(context).pushNamed(CatalogRouteScreen.routeName),
              child: const Text('Open Catalog (/catalog)'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.of(context)
                  .pushNamed(SettingsRouteScreen.routeName),
              child: const Text('Open Settings (/settings)'),
            ),
          ],
        ),
      ),
    );
  }
}

class CatalogRouteScreen extends StatelessWidget {
  const CatalogRouteScreen({super.key});

  static const String routeName = '/catalog';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catalog (/catalog)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Screen 2 reached via pushNamed'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.of(context)
                  .pushNamed(SettingsRouteScreen.routeName),
              child: const Text('Go to Settings (/settings)'),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsRouteScreen extends StatelessWidget {
  const SettingsRouteScreen({super.key});

  static const String routeName = '/settings';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings (/settings)')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.of(context)
              .popUntil((route) => route.settings.name == HomeRouteScreen.routeName),
          child: const Text('Return to Home'),
        ),
      ),
    );
  }
}
