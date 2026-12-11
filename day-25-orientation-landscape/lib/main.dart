import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const OrientationLandscapeApp());
}

class OrientationLandscapeApp extends StatelessWidget {
  const OrientationLandscapeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 25: Orientation & Landscape',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const OrientationAwareScreen(),
    );
  }
}

class OrientationAwareScreen extends StatefulWidget {
  const OrientationAwareScreen({super.key});

  @override
  State<OrientationAwareScreen> createState() => _OrientationAwareScreenState();
}

class _OrientationAwareScreenState extends State<OrientationAwareScreen> {
  bool _portraitOnly = false;

  Future<void> _togglePortraitLock(bool lockPortrait) async {
    setState(() {
      _portraitOnly = lockPortrait;
    });
    await SystemChrome.setPreferredOrientations(
      lockPortrait
          ? [DeviceOrientation.portraitUp]
          : [
              DeviceOrientation.portraitUp,
              DeviceOrientation.landscapeLeft,
              DeviceOrientation.landscapeRight,
            ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.orientationOf(context);
    final isLandscape = orientation == Orientation.landscape;

    final controlsPanel = Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Current Orientation: ${orientation.name}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              title: const Text('Lock Portrait Only'),
              subtitle: const Text('Calls SystemChrome.setPreferredOrientations'),
              value: _portraitOnly,
              onChanged: _togglePortraitLock,
            ),
          ],
        ),
      ),
    );

    final previewChart = Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: const SizedBox(
        height: 160,
        child: Center(
          child: Text('Alternative Landscape / Portrait Content Area'),
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Orientation & Landscape')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: isLandscape
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: Center(child: controlsPanel)),
                  const SizedBox(width: 16),
                  Expanded(child: Center(child: previewChart)),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  controlsPanel,
                  const SizedBox(height: 16),
                  previewChart,
                ],
              ),
      ),
    );
  }
}
