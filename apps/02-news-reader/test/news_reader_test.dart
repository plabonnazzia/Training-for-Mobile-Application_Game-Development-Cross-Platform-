import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'package:khobor_news_reader/main.dart';
import 'package:khobor_news_reader/models/article.dart';
import 'package:khobor_news_reader/repositories/news_repository.dart';
import 'package:khobor_news_reader/services/article_launcher.dart';

class _FakeNewsRepository implements NewsRepository {
  _FakeNewsRepository(this._handler);

  final Future<NewsResult> Function() _handler;

  @override
  Future<NewsResult> fetchTopHeadlines() => _handler();
}

final DateTime _fixedDate = DateTime.utc(2026, 11, 14);

final Article _sampleArticle = Article(
  source: const Source(id: 'bd', name: 'Chattogram Dev'),
  title: 'Flutter Hero Transitions',
  description: 'Detailed explanation of shared-element navigation.',
  url: 'https://docs.flutter.dev/ui/animations/hero-animations',
  imageUrl: null,
  publishedAt: _fixedDate,
);

void main() {
  test('1. Article and Source parse and serialize JSON cleanly', () {
    final article = Article.fromJson({
      'source': {'id': 'dev', 'name': 'Dev Wire'},
      'title': 'Day 35 Headline',
      'description': 'Summary',
      'url': 'https://example.com',
      'urlToImage': 'https://example.com/img.png',
      'publishedAt': '2026-11-10T08:00:00Z',
    });

    final roundTrip = Article.fromJson(article.toJson());
    expect(roundTrip.source.id, 'dev');
    expect(roundTrip.source.name, 'Dev Wire');
    expect(roundTrip.title, 'Day 35 Headline');
    expect(roundTrip.imageUrl, 'https://example.com/img.png');
  });

  test('2. Article.fromJson uses safe defaults for missing fields', () {
    final article = Article.fromJson(const {});
    expect(article.source.name, 'Unknown Source');
    expect(article.title, 'Untitled Article');
    expect(article.description, 'No summary available.');
  });

  test('3. HttpNewsRepository loads sample JSON when API key is empty',
      () async {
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

  test('4. HttpNewsRepository fetches live shape via MockClient', () async {
    final repo = HttpNewsRepository(
      client: MockClient((request) async {
        expect(request.url.queryParameters['apiKey'], 'abc123');
        return http.Response(
          jsonEncode({
            'articles': [
              {
                'source': {'name': 'Mock Wire'},
                'title': 'Live Mock Title',
                'description': 'Body',
                'url': 'https://example.com/live',
                'publishedAt': '2026-11-15T12:00:00Z',
              },
            ],
          }),
          200,
        );
      }),
      apiKey: 'abc123',
    );

    final result = await repo.fetchTopHeadlines();
    expect(result.isSampleData, isFalse);
    expect(result.articles.single.title, 'Live Mock Title');
  });

  test('5. HttpNewsRepository throws NewsException on non-200 status',
      () async {
    final repo = HttpNewsRepository(
      client: MockClient((_) async => http.Response('Unauthorized', 401)),
      apiKey: 'bad-key',
    );

    await expectLater(
      repo.fetchTopHeadlines(),
      throwsA(isA<NewsException>()),
    );
  });

  test('6. ArticleLauncher validates scheme and invokes injected launcher',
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

  testWidgets('7. HeadlinesScreen shows loading indicator while awaiting fetch',
      (tester) async {
    final completer = Completer<NewsResult>();
    final repo = _FakeNewsRepository(() => completer.future);

    await tester.pumpWidget(KhoborApp(repository: repo));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    completer.complete(const NewsResult(articles: [], isSampleData: false));
    await tester.pumpAndSettle();
  });

  testWidgets('8. HeadlinesScreen renders empty state when articles list empty',
      (tester) async {
    final repo = _FakeNewsRepository(
      () async => const NewsResult(articles: [], isSampleData: false),
    );

    await tester.pumpWidget(KhoborApp(repository: repo));
    await tester.pumpAndSettle();

    expect(find.text('No articles available right now.'), findsOneWidget);
  });

  testWidgets('9. HeadlinesScreen renders error state and retries on tap',
      (tester) async {
    int attempts = 0;
    final repo = _FakeNewsRepository(() async {
      attempts++;
      if (attempts == 1) {
        throw const NewsException('Network offline');
      }
      return NewsResult(
        articles: [_sampleArticle],
        isSampleData: true,
      );
    });

    await tester.pumpWidget(KhoborApp(repository: repo));
    await tester.pumpAndSettle();

    expect(find.text('Network offline'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Flutter Hero Transitions'), findsOneWidget);
    expect(
      find.textContaining('Sample data'),
      findsOneWidget,
    );
  });

  testWidgets(
      '10. Tapping an article opens detail via Hero and launches URL on button tap',
      (tester) async {
    Uri? openedUri;
    final repo = _FakeNewsRepository(
      () async => NewsResult(
        articles: [_sampleArticle],
        isSampleData: true,
      ),
    );
    final launcher = ArticleLauncher(
      launcher: (uri) async {
        openedUri = uri;
        return true;
      },
    );

    await tester.pumpWidget(KhoborApp(repository: repo, launcher: launcher));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Flutter Hero Transitions'));
    await tester.pumpAndSettle();

    expect(find.text('Detailed explanation of shared-element navigation.'),
        findsOneWidget);
    expect(find.byType(Hero), findsOneWidget);

    await tester.tap(find.text('Open full article'));
    await tester.pump();

    expect(
      openedUri?.toString(),
      'https://docs.flutter.dev/ui/animations/hero-animations',
    );
  });
}
