import 'package:material_ui/material_ui.dart';

import 'repositories/news_repository.dart';
import 'screens/headlines_screen.dart';
import 'services/article_launcher.dart';

void main() {
  runApp(KhoborApp(repository: HttpNewsRepository()));
}

class KhoborApp extends StatelessWidget {
  const KhoborApp({
    super.key,
    required this.repository,
    this.launcher = const ArticleLauncher(),
  });

  final NewsRepository repository;
  final ArticleLauncher launcher;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khobor — News Reader',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF006A4E)),
      ),
      home: HeadlinesScreen(
        repository: repository,
        launcher: launcher,
      ),
    );
  }
}
