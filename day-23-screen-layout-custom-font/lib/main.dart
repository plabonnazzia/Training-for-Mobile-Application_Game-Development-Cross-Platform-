import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const CustomFontLayoutApp());
}

class CustomFontLayoutApp extends StatelessWidget {
  const CustomFontLayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 23: Screen Layout & Custom Font',
      theme: ThemeData(
        fontFamily: 'HindSiliguri',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const CustomFontScreen(),
    );
  }
}

class CustomFontScreen extends StatelessWidget {
  const CustomFontScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Font Layout')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hind Siliguri Typography',
                      style: textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'বাংলা এবং English উভয় স্ক্রিপ্টেই স্পষ্ট ও পঠনযোগ্য ফন্ট।',
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Configured globally via ThemeData(fontFamily: "HindSiliguri") '
                      'and bundled locally under assets/fonts/ with OFL.txt.',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
