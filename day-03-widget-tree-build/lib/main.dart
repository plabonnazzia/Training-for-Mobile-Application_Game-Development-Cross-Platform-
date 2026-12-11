import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const WidgetTreeApp());
}

class WidgetTreeApp extends StatelessWidget {
  const WidgetTreeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 03: Widget Tree & build()',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const BuildScopeDemo(),
    );
  }
}

class BuildScopeDemo extends StatefulWidget {
  const BuildScopeDemo({super.key});

  @override
  State<BuildScopeDemo> createState() => _BuildScopeDemoState();
}

class _BuildScopeDemoState extends State<BuildScopeDemo> {
  int _counter = 0;
  int _parentBuilds = 0;
  final List<String> _buildLogs = <String>[];

  void _recordLog(String entry) {
    _buildLogs.add(entry);
    if (_buildLogs.length > 8) {
      _buildLogs.removeAt(0);
    }
  }

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    _parentBuilds++;
    _recordLog('Parent build #$_parentBuilds (counter=$_counter)');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Tree & Rebuild Scope'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Counter: $_counter (parent builds: $_parentBuilds)',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                // Because this widget is `const`, Flutter reuses the identical
                // instance and skips calling its build() on parent setState.
                const _ConstChildBanner(),
                const SizedBox(height: 8),
                // Non-const child gets a fresh Widget instance on every parent
                // rebuild, so its build() runs again every time.
                _NonConstChildBanner(
                  parentCounter: _counter,
                  onBuilt: (count) =>
                      _recordLog('Non-const child build #$count'),
                ),
                const SizedBox(height: 16),
                Text(
                  'Recent build() log:',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: Card(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: _buildLogs.length,
                      itemBuilder: (context, index) => Text(
                        _buildLogs[index],
                        style: const TextStyle(fontFamily: 'monospace'),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        tooltip: 'Increment counter',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _ConstChildBanner extends StatefulWidget {
  const _ConstChildBanner();

  @override
  State<_ConstChildBanner> createState() => _ConstChildBannerState();
}

class _ConstChildBannerState extends State<_ConstChildBanner> {
  int _builds = 0;

  @override
  Widget build(BuildContext context) {
    _builds++;
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text('const child build() count: $_builds'),
      ),
    );
  }
}

class _NonConstChildBanner extends StatefulWidget {
  const _NonConstChildBanner({
    required this.parentCounter,
    required this.onBuilt,
  });

  final int parentCounter;
  final void Function(int count) onBuilt;

  @override
  State<_NonConstChildBanner> createState() => _NonConstChildBannerState();
}

class _NonConstChildBannerState extends State<_NonConstChildBanner> {
  int _builds = 0;

  @override
  Widget build(BuildContext context) {
    _builds++;
    widget.onBuilt(_builds);
    return Card(
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          'Non-const child build() count: $_builds (sees ${widget.parentCounter})',
        ),
      ),
    );
  }
}
