// ignore_for_file: file_names
Future<String> fetchGreeting() {
  return Future<String>.delayed(
    const Duration(milliseconds: 50),
    () => 'Hello from a completed Future!',
  );
}

void main() {
  print('1. Scheduling Future...');
  fetchGreeting().then((value) {
    print('3. Received: $value');
  });
  print('2. main() continues before the Future completes.');
}
