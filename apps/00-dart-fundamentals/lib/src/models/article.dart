class Article {
  const Article({
    required this.sourceName,
    required this.title,
    required this.description,
    required this.url,
    required this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    final source = json['source'];
    final resolvedSource = source is Map<String, dynamic>
        ? (source['name'] as String? ?? 'Unknown')
        : (json['sourceName'] as String? ?? 'Unknown');

    return Article(
      sourceName: resolvedSource,
      title: json['title'] as String? ?? 'Untitled',
      description: json['description'] as String? ?? '',
      url: json['url'] as String? ?? '',
      publishedAt:
          DateTime.tryParse(json['publishedAt'] as String? ?? '') ??
              DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    );
  }

  final String sourceName;
  final String title;
  final String description;
  final String url;
  final DateTime publishedAt;

  Map<String, dynamic> toJson() {
    return {
      'sourceName': sourceName,
      'title': title,
      'description': description,
      'url': url,
      'publishedAt': publishedAt.toUtc().toIso8601String(),
    };
  }
}
