// ignore_for_file: file_names
import 'dart:convert';

import 'package:dartkit/dartkit.dart';

void main() {
  const rawProductJson = '{"id":"p99","title":"Laptop Stand","price":1850,"inStock":true}';
  final decoded = jsonDecode(rawProductJson) as Map<String, dynamic>;
  final product = Product.fromJson(decoded);

  print('Parsed Product -> title=${product.title}, price=${product.price}');
  print('Serialized back -> ${jsonEncode(product.toJson())}');
}
