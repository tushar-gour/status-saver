import 'package:share_plus/share_plus.dart';

import '../enums/media_type.dart';

class ShareService {
  const ShareService();

  Future<void> shareMedia({
    required String path,
    required MediaType mediaType,
  }) async {
    await SharePlus.instance.share(
      ShareParams(
        files: <XFile>[XFile(path)],
        text: mediaType.isImage
            ? 'Shared from Status Saver'
            : 'Video shared from Status Saver',
      ),
    );
  }
}
