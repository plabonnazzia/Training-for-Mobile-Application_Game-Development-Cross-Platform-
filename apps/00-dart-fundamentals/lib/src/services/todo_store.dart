import 'dart:convert';
import 'dart:io';

import '../models/todo.dart';

class TodoStore {
  TodoStore(this.file);

  final File file;

  Future<List<Todo>> loadAll() async {
    if (!await file.exists()) {
      return [];
    }
    final raw = await file.readAsString();
    if (raw.trim().isEmpty) {
      return [];
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => Todo.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveAll(List<Todo> todos) async {
    await file.parent.create(recursive: true);
    const encoder = JsonEncoder.withIndent('  ');
    await file.writeAsString(
      encoder.convert(todos.map((t) => t.toJson()).toList()),
    );
  }

  Future<Todo> add(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Todo title cannot be empty.');
    }
    final todos = await loadAll();
    final nextId =
        todos.isEmpty ? 1 : todos.map((t) => t.id).reduce((a, b) => a > b ? a : b) + 1;
    final todo = Todo(
      id: nextId,
      title: trimmed,
      done: false,
      createdAt: DateTime.now().toUtc(),
    );
    todos.add(todo);
    await saveAll(todos);
    return todo;
  }

  Future<Todo?> markDone(int id) async {
    final todos = await loadAll();
    final index = todos.indexWhere((t) => t.id == id);
    if (index == -1) return null;
    final updated = todos[index].copyWith(done: true);
    todos[index] = updated;
    await saveAll(todos);
    return updated;
  }

  Future<bool> remove(int id) async {
    final todos = await loadAll();
    final before = todos.length;
    todos.removeWhere((t) => t.id == id);
    if (todos.length == before) return false;
    await saveAll(todos);
    return true;
  }
}
