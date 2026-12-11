import 'dart:convert';

import '../models/article.dart';
import '../models/product.dart';
import '../models/todo.dart';

class ParsedModelsReport {
  const ParsedModelsReport({
    required this.kind,
    required this.itemsJson,
  });

  final String kind;
  final String itemsJson;
}

class JsonParserService {
  const JsonParserService();

  ParsedModelsReport parseAndFormat(String rawJson) {
    final decoded = jsonDecode(rawJson);
    const encoder = JsonEncoder.withIndent('  ');

    if (decoded is Map<String, dynamic> && decoded['articles'] is List) {
      final articles = (decoded['articles'] as List<dynamic>)
          .map((e) => Article.fromJson(e as Map<String, dynamic>).toJson())
          .toList();
      return ParsedModelsReport(
        kind: 'Article list (${articles.length})',
        itemsJson: encoder.convert(articles),
      );
    }

    if (decoded is List) {
      if (decoded.isEmpty) {
        return const ParsedModelsReport(kind: 'Empty list (0)', itemsJson: '[]');
      }
      final first = decoded.first as Map<String, dynamic>;
      if (first.containsKey('price')) {
        final products = decoded
            .map((e) => Product.fromJson(e as Map<String, dynamic>).toJson())
            .toList();
        return ParsedModelsReport(
          kind: 'Product list (${products.length})',
          itemsJson: encoder.convert(products),
        );
      }
      if (first.containsKey('done') || first.containsKey('id')) {
        final todos = decoded
            .map((e) => Todo.fromJson(e as Map<String, dynamic>).toJson())
            .toList();
        return ParsedModelsReport(
          kind: 'Todo list (${todos.length})',
          itemsJson: encoder.convert(todos),
        );
      }
    }

    return ParsedModelsReport(
      kind: 'Generic JSON',
      itemsJson: encoder.convert(decoded),
    );
  }
}
