import 'package:material_ui/material_ui.dart';

import '../models/article.dart';
import '../services/article_launcher.dart';

class ArticleDetailScreen extends StatelessWidget {
  const ArticleDetailScreen({
    super.key,
    required this.article,
    this.launcher = const ArticleLauncher(),
  });

  final Article article;
  final ArticleLauncher launcher;

  Future<void> _openInBrowser(BuildContext context) async {
    final opened = await launcher.openArticleUrl(article.url);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open the external article URL.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final formattedDate =
        article.publishedAt.toIso8601String().split('T').first;

    return Scaffold(
      appBar: AppBar(title: Text(article.source.name)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Hero(
                tag: article.heroTag,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: _buildCoverImage(colorScheme),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                article.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                '${article.source.name} • $formattedDate',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                article.description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              Semantics(
                button: true,
                label: 'Open full article in external browser',
                child: SizedBox(
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: () => _openInBrowser(context),
                    icon: const Icon(Icons.open_in_new),
                    label: const Text('Open full article'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCoverImage(ColorScheme colorScheme) {
    final fallback = Container(
      height: 220,
      color: colorScheme.secondaryContainer,
      alignment: Alignment.center,
      child: Icon(
        Icons.article_outlined,
        size: 56,
        color: colorScheme.onSecondaryContainer,
      ),
    );

    final imageUrl = article.imageUrl;
    if (imageUrl == null || imageUrl.isEmpty) {
      return fallback;
    }

    return Image.network(
      imageUrl,
      height: 220,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => fallback,
    );
  }
}
