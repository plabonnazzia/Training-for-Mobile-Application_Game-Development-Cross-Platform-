// ignore_for_file: file_names
abstract class BaseNotifier {
  String get channel;
  void logEvent(String message) => print('[$channel] $message');
}

mixin Timestamped {
  DateTime nowUtc() => DateTime.now().toUtc();
}

mixin RetryPolicy {
  int get maxRetries => 3;
}

class OrderNotifier extends BaseNotifier with Timestamped, RetryPolicy {
  @override
  String get channel => 'Orders';

  void notifyCreated(String orderId) {
    logEvent('Order $orderId created at ${nowUtc().toIso8601String()} (retries=$maxRetries)');
  }
}

void main() {
  final notifier = OrderNotifier();
  notifier.notifyCreated('ORD-101');
}
