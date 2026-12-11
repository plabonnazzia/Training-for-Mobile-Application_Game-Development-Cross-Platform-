import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const SetStateDemoApp());
}

class SetStateDemoApp extends StatelessWidget {
  const SetStateDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 14: setState',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const StepperAndColorScreen(),
    );
  }
}

class StepperAndColorScreen extends StatefulWidget {
  const StepperAndColorScreen({super.key});

  @override
  State<StepperAndColorScreen> createState() => _StepperAndColorScreenState();
}

class _StepperAndColorScreenState extends State<StepperAndColorScreen> {
  static const List<Color> _palette = [
    Colors.teal,
    Colors.indigo,
    Colors.amber,
    Colors.deepOrange,
  ];

  int _quantity = 1;
  int _colorIndex = 0;

  void _decrement() {
    if (_quantity <= 1) return;
    setState(() {
      _quantity--;
    });
  }

  void _increment() {
    setState(() {
      _quantity++;
    });
  }

  void _nextColor() {
    setState(() {
      _colorIndex = (_colorIndex + 1) % _palette.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedColor = _palette[_colorIndex];
    return Scaffold(
      appBar: AppBar(title: const Text('Quantity Stepper & Color')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: selectedColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'x$_quantity',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Decrease quantity',
                      onPressed: _quantity > 1 ? _decrement : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Quantity: $_quantity',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Increase quantity',
                      onPressed: _increment,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _nextColor,
                  icon: const Icon(Icons.palette_outlined),
                  label: const Text('Switch Color'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
