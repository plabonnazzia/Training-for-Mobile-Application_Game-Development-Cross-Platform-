import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ListViewBuilderInkWellApp());
}

class ListViewBuilderInkWellApp extends StatelessWidget {
  const ListViewBuilderInkWellApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 11: ListView.builder & InkWell',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const TopicsCatalogScreen(),
    );
  }
}

class TopicsCatalogScreen extends StatefulWidget {
  const TopicsCatalogScreen({super.key});

  @override
  State<TopicsCatalogScreen> createState() => _TopicsCatalogScreenState();
}

class _TopicsCatalogScreenState extends State<TopicsCatalogScreen> {
  final List<String> _items = List<String>.generate(
    25,
    (index) => 'Module Lesson #${index + 1}',
  );
  String _selectedLabel = 'Tap any card to see ripple feedback';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ListView.builder & InkWell')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Text(
                  _selectedLabel,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    final title = _items[index];
                    return Card(
                      clipBehavior: Clip.antiAlias,
                      margin: const EdgeInsets.only(bottom: 10),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _selectedLabel = 'Selected: $title';
                          });
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(content: Text('Opened $title')),
                            );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              CircleAvatar(child: Text('${index + 1}')),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    const Text(
                                      'Built lazily as you scroll',
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.touch_app_outlined),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
