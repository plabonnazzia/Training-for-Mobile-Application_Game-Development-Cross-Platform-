import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const NavigatorReturnValuesApp());
}

class NavigatorReturnValuesApp extends StatelessWidget {
  const NavigatorReturnValuesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 21: Navigator Return Values',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
      ),
      home: const SelectionCallerScreen(),
    );
  }
}

class SelectionCallerScreen extends StatefulWidget {
  const SelectionCallerScreen({super.key});

  @override
  State<SelectionCallerScreen> createState() => _SelectionCallerScreenState();
}

class _SelectionCallerScreenState extends State<SelectionCallerScreen> {
  String _chosenCity = 'None selected';

  Future<void> _pickCity() async {
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) => const CityPickerScreen(),
      ),
    );

    if (!mounted || result == null) return;
    setState(() {
      _chosenCity = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Return Value Caller')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Selected city: $_chosenCity',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _pickCity,
              child: const Text('Pick City'),
            ),
          ],
        ),
      ),
    );
  }
}

class CityPickerScreen extends StatefulWidget {
  const CityPickerScreen({super.key});

  @override
  State<CityPickerScreen> createState() => _CityPickerScreenState();
}

class _CityPickerScreenState extends State<CityPickerScreen> {
  final TextEditingController _customController = TextEditingController();

  @override
  void dispose() {
    _customController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const presets = ['Dhaka', 'Chattogram', 'Sylhet'];
    return Scaffold(
      appBar: AppBar(title: const Text('Choose a City')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              for (final city in presets)
                ListTile(
                  title: Text(city),
                  trailing: const Icon(Icons.check_circle_outline),
                  onTap: () => Navigator.of(context).pop(city),
                ),
              const Divider(height: 24),
              TextField(
                controller: _customController,
                decoration: const InputDecoration(
                  labelText: 'Or enter custom city',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () {
                  final trimmed = _customController.text.trim();
                  if (trimmed.isNotEmpty) {
                    Navigator.of(context).pop(trimmed);
                  }
                },
                child: const Text('Return Custom City'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
