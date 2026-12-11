import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MediaQueryAdaptiveApp());
}

class MediaQueryAdaptiveApp extends StatelessWidget {
  const MediaQueryAdaptiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 26: MediaQuery & Adaptive Widgets',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const MediaQueryAdaptiveScreen(),
    );
  }
}

class MediaQueryAdaptiveScreen extends StatefulWidget {
  const MediaQueryAdaptiveScreen({super.key});

  @override
  State<MediaQueryAdaptiveScreen> createState() =>
      _MediaQueryAdaptiveScreenState();
}

class _MediaQueryAdaptiveScreenState extends State<MediaQueryAdaptiveScreen> {
  bool _notifications = true;

  bool get _isApplePlatform =>
      defaultTargetPlatform == TargetPlatform.iOS ||
      defaultTargetPlatform == TargetPlatform.macOS;

  Future<void> _showAdaptiveConfirmation() {
    return showAdaptiveConfirmationDialog(
      context: context,
      title: 'Adaptive Dialog',
      message: _isApplePlatform
          ? 'Rendered with CupertinoAlertDialog for Apple platforms.'
          : 'Rendered with Material AlertDialog for Android/Web/Desktop.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final padding = MediaQuery.paddingOf(context);
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return Scaffold(
      appBar: AppBar(title: const Text('MediaQuery & Adaptive Widgets')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MediaQuery Metrics',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'size: ${size.width.toStringAsFixed(0)} x ${size.height.toStringAsFixed(0)}',
                      ),
                      Text('padding (safe area): $padding'),
                      Text('viewInsets (keyboard): $viewInsets'),
                      Text('platform: ${defaultTargetPlatform.name}'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      const Expanded(child: Text('Switch.adaptive')),
                      Switch.adaptive(
                        value: _notifications,
                        onChanged: (value) {
                          setState(() {
                            _notifications = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              AdaptiveActionButton(
                label: 'Show Adaptive Dialog',
                onPressed: _showAdaptiveConfirmation,
              ),
              const SizedBox(height: 12),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Tap to inspect viewInsets on mobile',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom adaptive button rendering CupertinoButton on Apple targets and
/// FilledButton elsewhere.
class AdaptiveActionButton extends StatelessWidget {
  const AdaptiveActionButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isApple = defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;

    if (isApple) {
      return CupertinoButton.filled(
        onPressed: onPressed,
        child: Text(label),
      );
    }
    return FilledButton(
      onPressed: onPressed,
      child: Text(label),
    );
  }
}

/// Adaptive dialog helper choosing CupertinoAlertDialog vs Material AlertDialog.
Future<void> showAdaptiveConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
}) {
  final isApple = defaultTargetPlatform == TargetPlatform.iOS ||
      defaultTargetPlatform == TargetPlatform.macOS;

  if (isApple) {
    return showCupertinoDialog<void>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
