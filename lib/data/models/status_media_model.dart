import '../../core/enums/media_type.dart';
import '../../domain/entities/status_media.dart';

class StatusMediaModel {
  const StatusMediaModel({
    required this.path,
    required this.name,
    required this.mediaType,
    required this.modifiedAt,
    required this.sizeBytes,
    required this.sourceFolder,
    required this.isSaved,
  });

  final String path;
  final String name;
  final MediaType mediaType;
  final DateTime modifiedAt;
  final int sizeBytes;
  final String sourceFolder;
  final bool isSaved;

  StatusMedia toEntity() {
    return StatusMedia(
      path: path,
      name: name,
      mediaType: mediaType,
      modifiedAt: modifiedAt,
      sizeBytes: sizeBytes,
      sourceFolder: sourceFolder,
      isSaved: isSaved,
    );
  }
}
