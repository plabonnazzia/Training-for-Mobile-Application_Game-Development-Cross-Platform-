import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ResponsiveAdaptiveApp());
}

class ResponsiveAdaptiveApp extends StatelessWidget {
  const ResponsiveAdaptiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 24: Responsive vs Adaptive',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const ResponsiveAdaptiveScreen(),
    );
  }
}

class ResponsiveAdaptiveScreen extends StatefulWidget {
  const ResponsiveAdaptiveScreen({super.key});

  @override
  State<ResponsiveAdaptiveScreen> createState() =>
      _ResponsiveAdaptiveScreenState();
}

class _ResponsiveAdaptiveScreenState extends State<ResponsiveAdaptiveScreen> {
  bool _compactMode = false;

  @override
  Widget build(BuildContext context) {
    final isApple = defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;

    return Scaffold(
      appBar: AppBar(title: const Text('Responsive & Adaptive')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final int columns = width >= 840
              ? 3
              : width >= 540
                  ? 2
                  : 1;
          final breakpointLabel = columns == 3
              ? 'Desktop (>=840px)'
              : columns == 2
                  ? 'Tablet (>=540px)'
                  : 'Mobile (<540px)';

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Text(
                          'Responsive Breakpoint: $breakpointLabel ($columns cols)',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        SwitchListTile.adaptive(
                          title: Text(
                            'Adaptive Switch (${isApple ? "Cupertino style" : "Material style"})',
                          ),
                          value: _compactMode,
                          onChanged: (val) =>
                              setState(() => _compactMode = val),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: _compactMode ? 3.0 : 2.0,
                  ),
                  itemCount: 6,
                  itemBuilder: (context, index) => Card(
                    color: Theme.of(context).colorScheme.secondaryContainer,
                    child: Center(child: Text('Tile #${index + 1}')),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
