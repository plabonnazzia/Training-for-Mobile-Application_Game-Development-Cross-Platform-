import 'dart:io';

import 'package:dartkit/dartkit.dart';

Future<void> main(List<String> arguments) async {
  final todoPath =
      Platform.environment['DARTKIT_TODO_FILE'] ?? '.dartkit_todos.json';
  final newsService = NewsService();
  final runner = DartKitRunner(
    todoStore: TodoStore(File(todoPath)),
    newsService: newsService,
    newsApiKey: Platform.environment['NEWS_API_KEY'],
  );

  try {
    final code = await runner.run(arguments);
    exitCode = code;
  } finally {
    newsService.close();
  }
}
