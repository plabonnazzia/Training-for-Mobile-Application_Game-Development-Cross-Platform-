import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const GridViewHeroApp());
}

class GridViewHeroApp extends StatelessWidget {
  const GridViewHeroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 36: GridView & Hero',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const GridGalleryScreen(),
    );
  }
}

class GalleryItem {
  const GalleryItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
}

const List<GalleryItem> _items = [
  GalleryItem(
    id: 'sundarbans',
    title: 'Sundarbans',
    subtitle: 'Mangrove forest delta',
    color: Colors.teal,
    icon: Icons.forest,
  ),
  GalleryItem(
    id: 'coxs',
    title: "Cox's Bazar",
    subtitle: 'Longest natural sea beach',
    color: Colors.blue,
    icon: Icons.beach_access,
  ),
  GalleryItem(
    id: 'sylhet',
    title: 'Sylhet Tea Hills',
    subtitle: 'Rolling green gardens',
    color: Colors.green,
    icon: Icons.terrain,
  ),
  GalleryItem(
    id: 'sajek',
    title: 'Sajek Valley',
    subtitle: 'Clouds above the ridge',
    color: Colors.indigo,
    icon: Icons.cloud,
  ),
];

class GridGalleryScreen extends StatelessWidget {
  const GridGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GridView & Hero')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 720 ? 4 : 2;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.0,
            ),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              final item = _items[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => GalleryDetailScreen(item: item),
                      ),
                    );
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Hero(
                        tag: 'gallery-${item.id}',
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: item.color,
                          child: Icon(item.icon, color: Colors.white, size: 30),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class GalleryDetailScreen extends StatelessWidget {
  const GalleryDetailScreen({super.key, required this.item});

  final GalleryItem item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Hero(
              tag: 'gallery-${item.id}',
              child: CircleAvatar(
                radius: 64,
                backgroundColor: item.color,
                child: Icon(item.icon, color: Colors.white, size: 56),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              item.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(item.subtitle),
          ],
        ),
      ),
    );
  }
}
