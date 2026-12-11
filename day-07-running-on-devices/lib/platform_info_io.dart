import 'dart:io' show Platform;

String readNativeOsDetails() {
  return '${Platform.operatingSystem} (${Platform.numberOfProcessors} cores)';
}
