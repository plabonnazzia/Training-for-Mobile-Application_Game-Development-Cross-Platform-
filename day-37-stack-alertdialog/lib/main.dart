import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const StackAlertDialogApp());
}

class StackAlertDialogApp extends StatelessWidget {
  const StackAlertDialogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 37: Stack & AlertDialog',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const StackOverlayScreen(),
    );
  }
}

class StackOverlayScreen extends StatefulWidget {
  const StackOverlayScreen({super.key});

  @override
  State<StackOverlayScreen> createState() => _StackOverlayScreenState();
}

class _StackOverlayScreenState extends State<StackOverlayScreen> {
  bool _isArchived = false;

  Future<void> _confirmToggleArchive() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_isArchived ? 'Restore item?' : 'Archive item?'),
        content: Text(
          _isArchived
              ? 'This will move the featured card back to active.'
              : 'This will mark the overlay card as archived.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() {
        _isArchived = !_isArchived;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Stack & AlertDialog')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 190,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: _isArchived
                                ? [Colors.grey.shade700, Colors.grey.shade500]
                                : [colorScheme.primary, colorScheme.tertiary],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Chip(
                          label: Text(_isArchived ? 'Archived' : 'Featured'),
                        ),
                      ),
                      const Positioned(
                        left: 16,
                        right: 16,
                        bottom: 16,
                        child: Text(
                          'Overlay Card via Stack & Positioned',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _confirmToggleArchive,
                  icon: Icon(_isArchived ? Icons.unarchive : Icons.archive),
                  label: Text(_isArchived ? 'Restore Card' : 'Archive Card'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
