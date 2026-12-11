import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'platform_info.dart';

void main() {
  runApp(const PlatformInfoApp());
}

class PlatformInfoApp extends StatelessWidget {
  const PlatformInfoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 07: Running on Devices',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const PlatformInfoScreen(),
    );
  }
}

class PlatformInfoScreen extends StatelessWidget {
  const PlatformInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final targetPlatform = defaultTargetPlatform.name;
    final runtimeEnvironment = kIsWeb ? 'Web (kIsWeb = true)' : 'Native VM/AOT';
    final osDetails = kIsWeb ? 'Browser sandbox' : readNativeOsDetails();

    return Scaffold(
      appBar: AppBar(title: const Text('Device & Platform Inspector')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.devices),
                    title: const Text('defaultTargetPlatform'),
                    subtitle: Text(targetPlatform),
                  ),
                  ListTile(
                    leading: const Icon(Icons.public),
                    title: const Text('Runtime'),
                    subtitle: Text(runtimeEnvironment),
                  ),
                  ListTile(
                    leading: const Icon(Icons.memory),
                    title: const Text('Guarded OS Info'),
                    subtitle: Text(osDetails),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
