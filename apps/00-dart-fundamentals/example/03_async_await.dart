// ignore_for_file: file_names
Future<String> loadUser(int id) async {
  await Future<void>.delayed(const Duration(milliseconds: 20));
  return 'User($id)';
}

Future<List<String>> loadOrdersFor(String user) async {
  await Future<void>.delayed(const Duration(milliseconds: 20));
  return ['$user-Order-1', '$user-Order-2'];
}

Future<void> main() async {
  try {
    final user = await loadUser(7);
    final orders = await loadOrdersFor(user);
    print('Sequential await -> $orders');

    // Parallel execution via Future.wait cuts total wait time.
    final parallel = await Future.wait([
      loadUser(1),
      loadUser(2),
    ]);
    print('Parallel Future.wait -> $parallel');
  } catch (e) {
    print('Error: $e');
  }
}
