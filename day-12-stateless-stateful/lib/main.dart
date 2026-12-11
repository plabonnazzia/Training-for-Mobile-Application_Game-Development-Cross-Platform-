import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const StatelessVsStatefulApp());
}

class StatelessVsStatefulApp extends StatelessWidget {
  const StatelessVsStatefulApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 12: Stateless vs Stateful',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
      ),
      home: const ComparisonScreen(),
    );
  }
}

class ComparisonScreen extends StatelessWidget {
  const ComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateless vs Stateful')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: const Padding(
            padding: EdgeInsets.all(16),
            child: LayoutBuilder(
              builder: _buildResponsivePair,
            ),
          ),
        ),
      ),
    );
  }

  static Widget _buildResponsivePair(
    BuildContext context,
    BoxConstraints constraints,
  ) {
    const statelessPanel = _StatelessCounterCard(count: 0);
    const statefulPanel = _StatefulCounterCard();

    if (constraints.maxWidth >= 560) {
      return const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: statelessPanel),
          SizedBox(width: 16),
          Expanded(child: statefulPanel),
        ],
      );
    }
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        statelessPanel,
        SizedBox(height: 16),
        statefulPanel,
      ],
    );
  }
}

class _StatelessCounterCard extends StatelessWidget {
  const _StatelessCounterCard({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'StatelessWidget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Fixed prop count: $count'),
            const SizedBox(height: 12),
            const OutlinedButton(
              onPressed: null,
              child: Text('Cannot mutate itself'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatefulCounterCard extends StatefulWidget {
  const _StatefulCounterCard();

  @override
  State<_StatefulCounterCard> createState() => _StatefulCounterCardState();
}

class _StatefulCounterCardState extends State<_StatefulCounterCard> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'StatefulWidget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Mutable state count: $_count'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => setState(() => _count++),
              child: const Text('Increment'),
            ),
          ],
        ),
      ),
    );
  }
}
