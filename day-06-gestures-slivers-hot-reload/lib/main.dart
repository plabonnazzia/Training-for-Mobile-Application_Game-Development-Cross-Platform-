import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const Day06App());
}

class Day06App extends StatelessWidget {
  const Day06App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 06: Gestures, Slivers & Splash',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
      ),
      home: const AnimatedSplashGate(),
    );
  }
}

/// Widget-based animated splash screen (native launch screens are documented
/// separately and require platform-native config).
class AnimatedSplashGate extends StatefulWidget {
  const AnimatedSplashGate({
    super.key,
    this.splashDuration = const Duration(milliseconds: 900),
  });

  final Duration splashDuration;

  @override
  State<AnimatedSplashGate> createState() => _AnimatedSplashGateState();
}

class _AnimatedSplashGateState extends State<AnimatedSplashGate>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.splashDuration,
    )
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() {
            _done = true;
          });
        }
      })
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_done) {
      return const SliversAndGesturesHome();
    }
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: _controller,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.85, end: 1.0).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.bolt,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 12),
                Text(
                  'Day 06 Playground',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SliversAndGesturesHome extends StatefulWidget {
  const SliversAndGesturesHome({super.key});

  @override
  State<SliversAndGesturesHome> createState() => _SliversAndGesturesHomeState();
}

class _SliversAndGesturesHomeState extends State<SliversAndGesturesHome> {
  String _gestureStatus = 'Try tap, double tap, long press, or drag';
  Offset _dragOffset = Offset.zero;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 150,
            pinned: true,
            flexibleSpace: const FlexibleSpaceBar(
              title: Text('Slivers & Gestures'),
            ),
            actions: [
              IconButton(
                tooltip: 'Open UI-only Counter',
                icon: const Icon(Icons.looks_one_outlined),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const DefaultCounterUiOnlyScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'GestureDetector Playground',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () => setState(() {
                      _gestureStatus = 'Single tap detected';
                    }),
                    onDoubleTap: () => setState(() {
                      _gestureStatus = 'Double tap detected';
                    }),
                    onLongPress: () => setState(() {
                      _gestureStatus = 'Long press detected';
                    }),
                    onPanUpdate: (details) => setState(() {
                      _dragOffset += details.delta;
                      _gestureStatus =
                          'Dragging (${_dragOffset.dx.toStringAsFixed(0)}, ${_dragOffset.dy.toStringAsFixed(0)})';
                    }),
                    child: Container(
                      height: 120,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _gestureStatus,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const DefaultCounterUiOnlyScreen(),
                        ),
                      );
                    },
                    child: const Text('View Default Counter App (UI Only)'),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Sliver List Items',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text('Sliver item #${index + 1}'),
                subtitle: const Text('Scrolls smoothly under SliverAppBar'),
              ),
              childCount: 12,
            ),
          ),
        ],
      ),
    );
  }
}

/// Day 06 UI-only recreation of Flutter's default counter screen (no increment logic yet;
/// stateful increment logic is added on Day 15).
class DefaultCounterUiOnlyScreen extends StatelessWidget {
  const DefaultCounterUiOnlyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page (UI Only)'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You have pushed the button this many times:'),
            Text(
              '0',
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: null,
        tooltip: 'Increment (UI only)',
        child: const Icon(Icons.add),
      ),
    );
  }
}
