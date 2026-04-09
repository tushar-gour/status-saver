import 'package:flutter/services.dart';

import '../enums/media_type.dart';

class WhatsappIntentService {
  const WhatsappIntentService();

  static const MethodChannel _channel = MethodChannel('status_saver/whatsapp');

  Future<bool> shareToWhatsApp({
    required String filePath,
    required MediaType mediaType,
    bool business = false,
  }) async {
    final bool? result = await _channel.invokeMethod<bool>('shareToWhatsApp', {
      'filePath': filePath,
      'mimeType': mediaType.mimeType,
      'business': business,
    });

    return result ?? false;
  }
}
