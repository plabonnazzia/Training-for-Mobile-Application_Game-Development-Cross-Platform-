class Source {
  const Source({
    this.id,
    required this.name,
  });

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(
      id: json['id'] as String?,
      name: json['name'] as String? ?? 'Unknown Source',
    );
  }

  final String? id;
  final String name;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class Article {
  const Article({
    required this.source,
    required this.title,
    required this.description,
    required this.url,
    this.imageUrl,
    required this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    final sourceJson = json['source'];
    return Article(
      source: sourceJson is Map<String, dynamic>
          ? Source.fromJson(sourceJson)
          : const Source(name: 'Unknown Source'),
      title: json['title'] as String? ?? 'Untitled Article',
      description: json['description'] as String? ?? 'No summary available.',
      url: json['url'] as String? ?? '',
      imageUrl: json['urlToImage'] as String?,
      publishedAt: DateTime.tryParse(json['publishedAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    );
  }

  final Source source;
  final String title;
  final String description;
  final String url;
  final String? imageUrl;
  final DateTime publishedAt;

  String get heroTag => 'article-hero-$url-$title';

  Map<String, dynamic> toJson() {
    return {
      'source': source.toJson(),
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': imageUrl,
      'publishedAt': publishedAt.toUtc().toIso8601String(),
    };
  }
}
