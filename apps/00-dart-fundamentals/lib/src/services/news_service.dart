import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/article.dart';
import '../sample_data.dart';

class NewsFetchResult {
  const NewsFetchResult({
    required this.articles,
    required this.isSampleData,
  });

  final List<Article> articles;
  final bool isSampleData;
}

class NewsService {
  NewsService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<NewsFetchResult> fetchHeadlines({String? apiKey}) async {
    final trimmedKey = apiKey?.trim() ?? '';
    if (trimmedKey.isEmpty) {
      return NewsFetchResult(
        articles: parseArticles(bundledSampleNewsJson),
        isSampleData: true,
      );
    }

    final uri = Uri.https('newsapi.org', '/v2/top-headlines', {
      'country': 'us',
      'apiKey': trimmedKey,
    });
    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw HttpExceptionWithStatus(
        statusCode: response.statusCode,
        message: 'News API request failed (${response.statusCode})',
      );
    }
    return NewsFetchResult(
      articles: parseArticles(response.body),
      isSampleData: false,
    );
  }

  static List<Article> parseArticles(String rawJson) {
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final list = decoded['articles'] as List<dynamic>? ?? const [];
    return list
        .map((item) => Article.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  void close() => _client.close();
}

class HttpExceptionWithStatus implements Exception {
  const HttpExceptionWithStatus({
    required this.statusCode,
    required this.message,
  });

  final int statusCode;
  final String message;

  @override
  String toString() => 'HttpExceptionWithStatus($statusCode): $message';
}
