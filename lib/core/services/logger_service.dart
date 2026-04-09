import 'package:flutter/foundation.dart';

class LoggerService {
  const LoggerService();

  void info(String message) {
    if (kDebugMode) {
      debugPrint('[INFO] $message');
    }
  }

  void error(String message, [Object? error]) {
    if (kDebugMode) {
      debugPrint('[ERROR] $message ${error ?? ''}');
    }
  }
}
