// ignore_for_file: file_names
void main() {
  final prices = <String, double>{
    'Rice': 75.0,
    'Lentils': 140.0,
    'Oil': 195.0,
  };

  final expensive = prices.entries
      .where((entry) => entry.value >= 100)
      .map((entry) => '${entry.key}: ${entry.value.toStringAsFixed(0)} BDT')
      .toList();

  final tags = <String>{};
  tags.addAll(['dart', 'cli', 'dart', 'async']);
  final total = prices.values.fold<double>(0, (sum, value) => sum + value);

  print('Filtered map entries: $expensive');
  print('Unique tags set: $tags');
  print('Total: $total');
}
