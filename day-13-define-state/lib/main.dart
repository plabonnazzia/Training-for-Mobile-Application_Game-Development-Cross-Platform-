import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const DefineStateApp());
}

class DefineStateApp extends StatelessWidget {
  const DefineStateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 13: Define a State',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
      ),
      home: const FavoriteToggleScreen(),
    );
  }
}

class FavoriteToggleScreen extends StatefulWidget {
  const FavoriteToggleScreen({super.key});

  @override
  State<FavoriteToggleScreen> createState() => _FavoriteToggleScreenState();
}

class _FavoriteToggleScreenState extends State<FavoriteToggleScreen> {
  bool _isLiked = false;

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Define a State')),
      body: Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  iconSize: 48,
                  tooltip: _isLiked ? 'Unlike' : 'Like',
                  onPressed: _toggleLike,
                  icon: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    color: _isLiked ? Colors.pink : Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                Text(_isLiked ? 'Liked!' : 'Tap the heart to like'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
