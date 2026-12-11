// ignore_for_file: file_names
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:dartkit/dartkit.dart';

Future<void> main() async {
  // Uses MockClient so this example runs deterministically offline.
  final mockClient = MockClient((request) async {
    return http.Response(bundledSampleNewsJson, 200);
  });

  final service = NewsService(client: mockClient);
  try {
    final result = await service.fetchHeadlines(apiKey: 'demo-key');
    for (final article in result.articles) {
      print('${article.sourceName}: ${article.title}');
    }
  } finally {
    service.close();
  }
}
