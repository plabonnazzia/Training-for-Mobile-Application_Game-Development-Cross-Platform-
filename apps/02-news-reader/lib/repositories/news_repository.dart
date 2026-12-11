import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;

import '../models/article.dart';

class NewsResult {
  const NewsResult({
    required this.articles,
    required this.isSampleData,
  });

  final List<Article> articles;
  final bool isSampleData;
}

abstract class NewsRepository {
  Future<NewsResult> fetchTopHeadlines();
}

class HttpNewsRepository implements NewsRepository {
  HttpNewsRepository({
    http.Client? client,
    String? apiKey,
    Future<String> Function(String path)? assetLoader,
  })  : _client = client ?? http.Client(),
        _apiKey =
            apiKey ?? const String.fromEnvironment('NEWS_API_KEY', defaultValue: ''),
        _assetLoader = assetLoader ?? rootBundle.loadString;

  final http.Client _client;
  final String _apiKey;
  final Future<String> Function(String path) _assetLoader;

  @override
  Future<NewsResult> fetchTopHeadlines() async {
    if (_apiKey.trim().isEmpty) {
      final raw = await _assetLoader('assets/sample_news.json');
      return NewsResult(
        articles: parseArticlesJson(raw),
        isSampleData: true,
      );
    }

    final uri = Uri.https('newsapi.org', '/v2/top-headlines', {
      'country': 'us',
      'apiKey': _apiKey.trim(),
    });
    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw NewsException('Failed to load headlines (HTTP ${response.statusCode})');
    }
    return NewsResult(
      articles: parseArticlesJson(response.body),
      isSampleData: false,
    );
  }

  static List<Article> parseArticlesJson(String rawJson) {
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final items = decoded['articles'] as List<dynamic>? ?? const [];
    return items
        .map((item) => Article.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

class NewsException implements Exception {
  const NewsException(this.message);
  final String message;

  @override
  String toString() => message;
}
