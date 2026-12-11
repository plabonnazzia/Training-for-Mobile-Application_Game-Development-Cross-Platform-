import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';

import 'package:khobor_news_reader/models/article.dart';
import 'package:khobor_news_reader/repositories/news_repository.dart';
import 'package:khobor_news_reader/services/article_launcher.dart';

void main() {
  test('Article and Source parse and serialize JSON cleanly', () {
    final article = Article.fromJson({
      'source': {'id': 'dev', 'name': 'Dev Wire'},
      'title': 'Day 32 Headline',
      'description': 'Summary',
      'url': 'https://example.com',
      'urlToImage': 'https://example.com/img.png',
      'publishedAt': '2026-11-10T08:00:00Z',
    });

    final roundTrip = Article.fromJson(article.toJson());
    expect(roundTrip.source.name, 'Dev Wire');
    expect(roundTrip.title, 'Day 32 Headline');
  });

  test('HttpNewsRepository loads sample JSON when API key is empty', () async {
    final repo = HttpNewsRepository(
      client: MockClient((_) async => throw StateError('No network')),
      apiKey: '',
      assetLoader: (_) async =>
          '{"status":"ok","articles":[{"source":{"name":"Sample"},"title":"Offline Story","description":"Desc","url":"https://example.com","publishedAt":"2026-11-10T08:00:00Z"}]}',
    );

    final result = await repo.fetchTopHeadlines();
    expect(result.isSampleData, isTrue);
    expect(result.articles.single.title, 'Offline Story');
  });

  test('ArticleLauncher validates scheme and invokes injected launcher',
      () async {
    Uri? launched;
    final launcher = ArticleLauncher(
      launcher: (uri) async {
        launched = uri;
        return true;
      },
    );

    expect(await launcher.openArticleUrl('javascript:alert(1)'), isFalse);
    expect(launched, isNull);

    expect(await launcher.openArticleUrl('https://dart.dev/guides'), isTrue);
    expect(launched?.host, 'dart.dev');
  });
}
