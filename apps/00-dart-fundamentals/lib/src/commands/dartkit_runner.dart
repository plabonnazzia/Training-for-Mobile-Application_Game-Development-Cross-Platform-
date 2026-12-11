import 'dart:io';

import '../services/json_parser_service.dart';
import '../services/news_service.dart';
import '../services/todo_store.dart';

class DartKitRunner {
  DartKitRunner({
    required this.todoStore,
    required this.newsService,
    this.parserService = const JsonParserService(),
    this.newsApiKey,
    void Function(String line)? out,
    void Function(String line)? err,
  })  : _out = out ?? stdout.writeln,
        _err = err ?? stderr.writeln;

  final TodoStore todoStore;
  final NewsService newsService;
  final JsonParserService parserService;
  final String? newsApiKey;
  final void Function(String line) _out;
  final void Function(String line) _err;

  Future<int> run(List<String> args) async {
    if (args.isEmpty || args.first == 'help' || args.first == '--help') {
      _printHelp();
      return 0;
    }

    final command = args.first;
    final rest = args.sublist(1);

    switch (command) {
      case 'todo':
        return _handleTodo(rest);
      case 'fetch-news':
        return _handleFetchNews();
      case 'parse':
        return _handleParse(rest);
      default:
        _err('Unknown command: $command');
        _printHelp();
        return 64;
    }
  }

  Future<int> _handleTodo(List<String> args) async {
    if (args.isEmpty) {
      _err('Usage: dartkit todo <add|list|done|remove> [arg]');
      return 64;
    }
    final action = args.first;
    final rest = args.sublist(1);

    switch (action) {
      case 'add':
        final title = rest.join(' ').trim();
        if (title.isEmpty) {
          _err('Provide a todo title: dartkit todo add "Buy milk"');
          return 64;
        }
        final created = await todoStore.add(title);
        _out('Added #${created.id}: ${created.title}');
        return 0;
      case 'list':
        final todos = await todoStore.loadAll();
        if (todos.isEmpty) {
          _out('No todos yet.');
          return 0;
        }
        for (final t in todos) {
          final mark = t.done ? 'x' : ' ';
          _out('[${t.id}] [$mark] ${t.title}');
        }
        return 0;
      case 'done':
        final id = int.tryParse(rest.isEmpty ? '' : rest.first);
        if (id == null) {
          _err('Provide a numeric todo id: dartkit todo done 1');
          return 64;
        }
        final updated = await todoStore.markDone(id);
        if (updated == null) {
          _err('Todo #$id not found.');
          return 1;
        }
        _out('Completed #${updated.id}: ${updated.title}');
        return 0;
      case 'remove':
        final id = int.tryParse(rest.isEmpty ? '' : rest.first);
        if (id == null) {
          _err('Provide a numeric todo id: dartkit todo remove 1');
          return 64;
        }
        final removed = await todoStore.remove(id);
        if (!removed) {
          _err('Todo #$id not found.');
          return 1;
        }
        _out('Removed #$id');
        return 0;
      default:
        _err('Unknown todo action: $action');
        return 64;
    }
  }

  Future<int> _handleFetchNews() async {
    try {
      final result = await newsService.fetchHeadlines(apiKey: newsApiKey);
      if (result.isSampleData) {
        _out('[Sample data — set NEWS_API_KEY for live NewsAPI]');
      }
      for (var i = 0; i < result.articles.length; i++) {
        final a = result.articles[i];
        _out('${i + 1}. ${a.title} (${a.sourceName})');
      }
      return 0;
    } catch (e) {
      _err('Failed to fetch news: $e');
      return 1;
    }
  }

  Future<int> _handleParse(List<String> args) async {
    if (args.isEmpty) {
      _err('Usage: dartkit parse <file.json>');
      return 64;
    }
    final file = File(args.first);
    if (!await file.exists()) {
      _err('File not found: ${args.first}');
      return 1;
    }
    try {
      final raw = await file.readAsString();
      final report = parserService.parseAndFormat(raw);
      _out('Detected: ${report.kind}');
      _out(report.itemsJson);
      return 0;
    } catch (e) {
      _err('Failed to parse JSON: $e');
      return 1;
    }
  }

  void _printHelp() {
    _out('''
DartKit CLI (C0 — Days 27-31)
Usage: dart run bin/dartkit.dart <command> [arguments]

Commands:
  todo add <title>     Add a new todo item
  todo list            List saved todos
  todo done <id>       Mark a todo as done
  todo remove <id>     Remove a todo item
  fetch-news           Fetch news headlines (uses bundled sample when NEWS_API_KEY is unset)
  parse <file.json>    Parse JSON into Article/Product/Todo models and pretty-print
  help                 Show this help message
''');
  }
}
