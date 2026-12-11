// ignore_for_file: file_names
Future<int> parsePositiveId(String raw) {
  return Future<int>.delayed(const Duration(milliseconds: 20), () {
    final parsed = int.tryParse(raw);
    if (parsed == null || parsed <= 0) {
      throw FormatException('Invalid positive ID: "$raw"');
    }
    return parsed;
  });
}

void main() {
  parsePositiveId('42')
      .then((id) => 'User #$id')
      .then(print)
      .catchError((Object err) {
        print('Caught error: $err');
        return null;
      });

  parsePositiveId('abc')
      .then((id) => print('Success: $id'))
      .catchError((Object err) => print('Handled failure: $err'))
      .whenComplete(() => print('Cleanup always runs in whenComplete().'));
}
