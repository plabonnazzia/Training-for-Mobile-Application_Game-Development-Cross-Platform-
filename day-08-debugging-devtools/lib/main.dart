import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import 'fixed/fixed_examples.dart';

void main() {
  // Toggle in debug mode or via Dart DevTools to highlight repainted layers:
  // debugRepaintRainbowEnabled = true;
  runApp(const DebuggingDemoApp());
}

class DebuggingDemoApp extends StatelessWidget {
  const DebuggingDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 08: Debugging & DevTools',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
      ),
      home: const DebuggingHomeScreen(),
    );
  }
}

class DebuggingHomeScreen extends StatefulWidget {
  const DebuggingHomeScreen({super.key});

  @override
  State<DebuggingHomeScreen> createState() => _DebuggingHomeScreenState();
}

class _DebuggingHomeScreenState extends State<DebuggingHomeScreen> {
  int _staticBuildCount = 0;
  bool _rainbowEnabled = false;

  void _toggleRepaintRainbow(bool value) {
    setState(() {
      _rainbowEnabled = value;
      debugRepaintRainbowEnabled = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Debugging & Fixed Examples')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Repaint Rainbow (debugRepaintRainbowEnabled)'),
            subtitle: const Text(
              'Draws rotating colored borders around layers when they repaint',
            ),
            value: _rainbowEnabled,
            onChanged: _toggleRepaintRainbow,
          ),
          const Divider(),
          const Text('1. Overflow Fix (Expanded):'),
          const SizedBox(height: 8),
          const FixedOverflowRow(),
          const Divider(height: 24),
          const Text('2. Null-Safe Greeting Fix (?? fallback):'),
          const SizedBox(height: 8),
          const FixedNullGreeting(nickname: null),
          const Divider(height: 24),
          Text('3. Scoped Rebuild Fix (static builds: $_staticBuildCount):'),
          const SizedBox(height: 8),
          FixedScopedRebuildCounter(
            onStaticPanelBuilt: () => _staticBuildCount++,
          ),
        ],
      ),
    );
  }
}
