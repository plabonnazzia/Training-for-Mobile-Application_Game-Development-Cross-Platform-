import 'package:material_ui/material_ui.dart';

/// Fix 1: Wrap long text in Expanded with ellipsis so Row stays bounded.
class FixedOverflowRow extends StatelessWidget {
  const FixedOverflowRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 180,
      child: Row(
        children: [
          Icon(Icons.check_circle),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'This long title wraps or truncates cleanly inside Expanded',
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}

/// Fix 2: Provide a safe default instead of using `!` on nullable data.
class FixedNullGreeting extends StatelessWidget {
  const FixedNullGreeting({super.key, this.nickname});

  final String? nickname;

  @override
  Widget build(BuildContext context) {
    final displayName = nickname ?? 'Guest';
    return Text('Hello, $displayName');
  }
}

/// Fix 3: Isolate mutable counter state in its own leaf StatefulWidget and
/// keep the static sibling `const` so it builds only once.
class FixedScopedRebuildCounter extends StatelessWidget {
  const FixedScopedRebuildCounter({
    super.key,
    required this.onStaticPanelBuilt,
  });

  final VoidCallback onStaticPanelBuilt;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _LeafCounterButton(),
        const SizedBox(height: 8),
        _StaticPanel(onBuilt: onStaticPanelBuilt),
      ],
    );
  }
}

class _LeafCounterButton extends StatefulWidget {
  const _LeafCounterButton();

  @override
  State<_LeafCounterButton> createState() => _LeafCounterButtonState();
}

class _LeafCounterButtonState extends State<_LeafCounterButton> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => setState(() => _count++),
      child: Text('Increment ($_count)'),
    );
  }
}

class _StaticPanel extends StatelessWidget {
  const _StaticPanel({required this.onBuilt});

  final VoidCallback onBuilt;

  @override
  Widget build(BuildContext context) {
    onBuilt();
    return const Text('Static header built once when parent builds');
  }
}
