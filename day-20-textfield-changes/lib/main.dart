import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const TextFieldChangesApp());
}

class TextFieldChangesApp extends StatelessWidget {
  const TextFieldChangesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 20: TextField Changes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const LiveTextPreviewScreen(),
    );
  }
}

class LiveTextPreviewScreen extends StatefulWidget {
  const LiveTextPreviewScreen({super.key});

  @override
  State<LiveTextPreviewScreen> createState() => _LiveTextPreviewScreenState();
}

class _LiveTextPreviewScreenState extends State<LiveTextPreviewScreen> {
  final TextEditingController _bioController = TextEditingController();
  String _name = '';

  @override
  void initState() {
    super.initState();
    _bioController.addListener(_onBioChanged);
  }

  void _onBioChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _bioController
      ..removeListener(_onBioChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bioText = _bioController.text;
    return Scaffold(
      appBar: AppBar(title: const Text('Live TextField Preview')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Name (via onChanged)',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    _name = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _bioController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'Bio (via TextEditingController)',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    tooltip: 'Clear bio',
                    icon: const Icon(Icons.clear),
                    onPressed: _bioController.clear,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Live Preview',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text('Name: ${_name.isEmpty ? "(empty)" : _name}'),
                      const SizedBox(height: 4),
                      Text(
                        'Bio (${bioText.length} chars): '
                        '${bioText.isEmpty ? "(empty)" : bioText}',
                      ),
                    ],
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
