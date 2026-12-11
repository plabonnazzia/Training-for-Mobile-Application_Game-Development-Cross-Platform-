import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const NavigatorPopApp());
}

class NavigatorPopApp extends StatelessWidget {
  const NavigatorPopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 17: Navigator.pop & PopScope',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const DetailConfirmScreen(),
              ),
            );
          },
          child: const Text('Open Protected Detail'),
        ),
      ),
    );
  }
}

class DetailConfirmScreen extends StatefulWidget {
  const DetailConfirmScreen({super.key});

  @override
  State<DetailConfirmScreen> createState() => _DetailConfirmScreenState();
}

class _DetailConfirmScreenState extends State<DetailConfirmScreen> {
  bool _hasUnsavedChanges = true;

  Future<void> _confirmAndPop() async {
    if (!_hasUnsavedChanges) {
      Navigator.of(context).pop();
      return;
    }

    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Discard changes?'),
        content: const Text('You have unsaved edits on this detail screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Stay'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Leave'),
          ),
        ],
      ),
    );

    if (shouldLeave == true && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_hasUnsavedChanges,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _confirmAndPop();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Protected Detail')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  title: const Text('Simulate unsaved changes'),
                  value: _hasUnsavedChanges,
                  onChanged: (value) {
                    setState(() {
                      _hasUnsavedChanges = value;
                    });
                  },
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _confirmAndPop,
                  child: const Text('Go Back (pop)'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
