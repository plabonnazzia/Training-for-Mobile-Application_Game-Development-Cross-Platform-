import 'package:material_ui/material_ui.dart';

/// 1. Deliberate RenderFlex overflow: long text inside Row without Expanded.
class BuggyOverflowRow extends StatelessWidget {
  const BuggyOverflowRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 180,
      child: Row(
        children: [
          Icon(Icons.warning),
          Text(
            'This long title overflows a 180px Row without Expanded or Flexible',
          ),
        ],
      ),
    );
  }
}

/// 2. Deliberate null check error: bang operator (!) on a nullable value.
class BuggyNullGreeting extends StatelessWidget {
  const BuggyNullGreeting({super.key, this.nickname});

  final String? nickname;

  @override
  Widget build(BuildContext context) {
    // Intentional bug for debugging practice: throws TypeError when nickname is null.
    final String forced = nickname!;
    return Text('Hello, $forced');
  }
}

/// 3. Deliberate needless rebuilds: parent rebuilds an expensive static subtree
/// because it is not extracted as a const leaf widget.
class BuggyNeedlessRebuildCounter extends StatefulWidget {
  const BuggyNeedlessRebuildCounter({
    super.key,
    required this.onStaticPanelBuilt,
  });

  final VoidCallback onStaticPanelBuilt;

  @override
  State<BuggyNeedlessRebuildCounter> createState() =>
      _BuggyNeedlessRebuildCounterState();
}

class _BuggyNeedlessRebuildCounterState
    extends State<BuggyNeedlessRebuildCounter> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ElevatedButton(
          onPressed: () => setState(() => _count++),
          child: Text('Increment ($_count)'),
        ),
        const SizedBox(height: 8),
        _UnoptimizedStaticPanel(onBuilt: widget.onStaticPanelBuilt),
      ],
    );
  }
}

class _UnoptimizedStaticPanel extends StatelessWidget {
  const _UnoptimizedStaticPanel({required this.onBuilt});

  final VoidCallback onBuilt;

  @override
  Widget build(BuildContext context) {
    onBuilt();
    return const Text('Static header that should not rebuild on every tap');
  }
}
