import 'package:flutter/services.dart';

class MediaScannerService {
  const MediaScannerService();

  static const MethodChannel _channel = MethodChannel(
    'status_saver/media_scanner',
  );

  Future<void> scanFile(String path) async {
    await _channel.invokeMethod<void>('scanFile', {'path': path});
  }
}
