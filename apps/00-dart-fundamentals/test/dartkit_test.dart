import 'dart:convert';
import 'dart:io';

import 'package:dartkit/dartkit.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

void main() {
  group('Future and async/await behavior', () {
    test('Future.delayed resolves expected value', () async {
      final value = await Future<String>.delayed(
        const Duration(milliseconds: 10),
        () => 'completed',
      );
      expect(value, 'completed');
    });

    test('Future.wait combines parallel async computations', () async {
      final results = await Future.wait([
        Future<int>.delayed(const Duration(milliseconds: 10), () => 10),
        Future<int>.delayed(const Duration(milliseconds: 5), () => 20),
      ]);
      expect(results, [10, 20]);
    });

    test('async function error propagates to throwsA', () async {
      Future<void> failSoon() async {
        await Future<void>.delayed(const Duration(milliseconds: 5));
        throw const FormatException('bad payload');
      }

      await expectLater(failSoon(), throwsFormatException);
    });
  });

  group('Model JSON round-trip & JsonParserService', () {
    test('Article.fromJson and toJson preserve nested source and fields', () {
      final article = Article.fromJson({
        'source': {'id': 'abc', 'name': 'Tech Daily'},
        'title': 'Dart CLI Patterns',
        'description': 'Clean CLI design',
        'url': 'https://example.com/dart',
        'publishedAt': '2026-10-15T09:30:00Z',
      });

      final roundTrip = Article.fromJson(article.toJson());
      expect(roundTrip.sourceName, 'Tech Daily');
      expect(roundTrip.title, 'Dart CLI Patterns');
      expect(roundTrip.url, 'https://example.com/dart');
      expect(roundTrip.publishedAt.toUtc().year, 2026);
    });

    test('Product.fromJson and toJson round-trip int and double prices', () {
      final product = Product.fromJson({
        'id': 'p1',
        'title': 'Keyboard',
        'price': 3500,
        'inStock': true,
      });

      final roundTrip = Product.fromJson(product.toJson());
      expect(roundTrip.id, 'p1');
      expect(roundTrip.price, 3500.0);
      expect(roundTrip.inStock, isTrue);
    });

    test('Todo.fromJson and toJson round-trip with copyWith', () {
      final todo = Todo.fromJson({
        'id': 1,
        'title': 'Study Futures',
        'done': false,
        'createdAt': '2026-10-15T10:00:00Z',
      });
      final doneTodo = todo.copyWith(done: true);
      final roundTrip = Todo.fromJson(doneTodo.toJson());

      expect(roundTrip.id, 1);
      expect(roundTrip.title, 'Study Futures');
      expect(roundTrip.done, isTrue);
    });

    test('JsonParserService detects Product list and Article envelope', () {
      const parser = JsonParserService();
      final productReport = parser.parseAndFormat(
        '[{"id":"p1","title":"Mouse","price":800,"inStock":true}]',
      );
      expect(productReport.kind, 'Product list (1)');

      final articleReport = parser.parseAndFormat(bundledSampleNewsJson);
      expect(articleReport.kind, 'Article list (2)');
    });
  });

  group('TodoStore file persistence', () {
    late Directory tempDir;
    late TodoStore store;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('dartkit_test_');
      store = TodoStore(File('${tempDir.path}/todos.json'));
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('add, loadAll, markDone, and remove persist to JSON file', () async {
      expect(await store.loadAll(), isEmpty);

      final first = await store.add('Practice async/await');
      final second = await store.add('Build DartKit');
      expect(first.id, 1);
      expect(second.id, 2);

      final done = await store.markDone(1);
      expect(done?.done, isTrue);

      final removed = await store.remove(2);
      expect(removed, isTrue);

      final remaining = await store.loadAll();
      expect(remaining.length, 1);
      expect(remaining.first.id, 1);
      expect(remaining.first.done, isTrue);
    });

    test('add throws ArgumentError on blank title', () async {
      await expectLater(store.add('   '), throwsArgumentError);
    });
  });

  group('NewsService with MockClient (offline)', () {
    test('returns bundled sample data when apiKey is omitted', () async {
      final client = MockClient((_) async => throw StateError('No network'));
      final service = NewsService(client: client);
      final result = await service.fetchHeadlines();

      expect(result.isSampleData, isTrue);
      expect(result.articles.length, 2);
      expect(result.articles.first.sourceName, 'Dart Weekly Sample');
    });

    test('parses API payload via MockClient when apiKey is provided', () async {
      final client = MockClient((request) async {
        expect(request.url.host, 'newsapi.org');
        expect(request.url.queryParameters['apiKey'], 'test-key');
        return http.Response(
          jsonEncode({
            'status': 'ok',
            'articles': [
              {
                'source': {'name': 'Mock Wire'},
                'title': 'Mocked Headline',
                'description': 'Fetched via MockClient',
                'url': 'https://example.com/mock',
                'publishedAt': '2026-11-01T00:00:00Z',
              },
            ],
          }),
          200,
        );
      });

      final service = NewsService(client: client);
      final result = await service.fetchHeadlines(apiKey: 'test-key');

      expect(result.isSampleData, isFalse);
      expect(result.articles.length, 1);
      expect(result.articles.first.title, 'Mocked Headline');
    });

    test('throws HttpExceptionWithStatus on non-200 response', () async {
      final client = MockClient(
        (_) async => http.Response('{"message":"Unauthorized"}', 401),
      );
      final service = NewsService(client: client);

      await expectLater(
        service.fetchHeadlines(apiKey: 'bad-key'),
        throwsA(isA<HttpExceptionWithStatus>()),
      );
    });
  });

  group('DartKitRunner CLI commands', () {
    late Directory tempDir;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('dartkit_cli_');
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('help and todo subcommands produce expected output and exit codes',
        () async {
      final outLines = <String>[];
      final errLines = <String>[];
      final store = TodoStore(File('${tempDir.path}/todos.json'));
      final newsService = NewsService(
        client: MockClient((_) async => http.Response(bundledSampleNewsJson, 200)),
      );
      final runner = DartKitRunner(
        todoStore: store,
        newsService: newsService,
        out: outLines.add,
        err: errLines.add,
      );

      expect(await runner.run(['help']), 0);
      expect(outLines.join('\n'), contains('DartKit CLI'));

      outLines.clear();
      expect(await runner.run(['todo', 'add', 'Write tests']), 0);
      expect(outLines.first, contains('Added #1: Write tests'));

      outLines.clear();
      expect(await runner.run(['todo', 'list']), 0);
      expect(outLines.first, '[1] [ ] Write tests');
      expect(errLines, isEmpty);
    });

    test('fetch-news and parse subcommands work offline', () async {
      final outLines = <String>[];
      final errLines = <String>[];
      final sampleFile = File('${tempDir.path}/products.json')
        ..writeAsStringSync(
          '[{"id":"p1","title":"Stand","price":950,"inStock":true}]',
        );

      final runner = DartKitRunner(
        todoStore: TodoStore(File('${tempDir.path}/todos.json')),
        newsService: NewsService(
          client: MockClient((_) async => throw StateError('unused')),
        ),
        out: outLines.add,
        err: errLines.add,
      );

      expect(await runner.run(['fetch-news']), 0);
      expect(outLines.join('\n'), contains('[Sample data'));

      outLines.clear();
      expect(await runner.run(['parse', sampleFile.path]), 0);
      expect(outLines.first, 'Detected: Product list (1)');
      expect(errLines, isEmpty);
    });
  });
}
