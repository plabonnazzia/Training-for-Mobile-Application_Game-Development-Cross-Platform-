import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ButtonsTextAnimationsApp());
}

class ButtonsTextAnimationsApp extends StatelessWidget {
  const ButtonsTextAnimationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 05: Buttons, Text & Animations',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const GalleryScreen(),
    );
  }
}

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  String _lastPressed = 'None yet';
  bool _visible = true;
  double _targetScale = 1.0;

  void _onButtonPressed(String label) {
    setState(() {
      _lastPressed = label;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buttons, Text & Animations')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Last pressed: $_lastPressed',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: () => _onButtonPressed('ElevatedButton'),
                    child: const Text('Elevated'),
                  ),
                  TextButton(
                    onPressed: () => _onButtonPressed('TextButton'),
                    child: const Text('Text'),
                  ),
                  OutlinedButton(
                    onPressed: () => _onButtonPressed('OutlinedButton'),
                    child: const Text('Outlined'),
                  ),
                  IconButton(
                    tooltip: 'Favorite icon button',
                    onPressed: () => _onButtonPressed('IconButton'),
                    icon: const Icon(Icons.favorite),
                  ),
                ],
              ),
              const Divider(height: 32),
              Text(
                'TextStyle & Decoration Samples',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              const Text(
                'Bold + Letter Spacing',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const Text(
                'Wavy Underline Accent',
                style: TextStyle(
                  fontSize: 16,
                  decoration: TextDecoration.underline,
                  decorationStyle: TextDecorationStyle.wavy,
                  decorationThickness: 2,
                ),
              ),
              const Text(
                'Original Price (Line-through)',
                style: TextStyle(
                  fontSize: 16,
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                ),
              ),
              const Divider(height: 32),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _visible = !_visible;
                        });
                      },
                      child: Text(_visible ? 'Fade Out' : 'Fade In'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _targetScale = _targetScale == 1.0 ? 1.15 : 1.0;
                        });
                      },
                      child: const Text('Pulse Box'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              AnimatedOpacity(
                opacity: _visible ? 1.0 : 0.15,
                duration: const Duration(milliseconds: 300),
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 1.0, end: _targetScale),
                  duration: const Duration(milliseconds: 300),
                  builder: (context, scale, child) {
                    return Transform.scale(scale: scale, child: child);
                  },
                  child: Card(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    child: const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: Text('Implicitly Animated Banner'),
                      ),
                    ),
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
