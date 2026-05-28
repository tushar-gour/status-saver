import 'dart:io';

import 'package:path/path.dart' as p;

import '../../../core/constants/storage_paths.dart';
import '../../../core/enums/media_type.dart';
import '../../models/status_media_model.dart';

class StatusLocalDataSource {
  const StatusLocalDataSource();

  Future<List<StatusMediaModel>> fetchStatuses({
    required Set<String> savedFileNames,
  }) async {
    final List<StatusMediaModel> statuses = <StatusMediaModel>[];

    for (final String folder in StoragePaths.defaultStatusFolders) {
      final List<File> files = _readMediaFiles(folder);
      for (final File entity in files) {
        if (!entity.existsSync()) {
          continue;
        }

        final String extension = p.extension(entity.path).toLowerCase();
        final MediaType? mediaType = _resolveMediaType(extension);
        if (mediaType == null) {
          continue;
        }

        final FileStat stat = entity.statSync();
        final String name = p.basename(entity.path);
        statuses.add(
          StatusMediaModel(
            path: entity.path,
            name: name,
            mediaType: mediaType,
            modifiedAt: stat.modified,
            sizeBytes: stat.size,
            sourceFolder: p.dirname(entity.path),
            isSaved: savedFileNames.contains(name),
          ),
        );
      }
    }

    statuses.sort(
      (StatusMediaModel a, StatusMediaModel b) =>
          b.modifiedAt.compareTo(a.modifiedAt),
    );

    final Map<String, StatusMediaModel> deduped = <String, StatusMediaModel>{};
    for (final StatusMediaModel item in statuses) {
      deduped[item.path] = item;
    }

    return deduped.values.toList();
  }

  List<File> _readMediaFiles(String folder) {
    final Directory directory = Directory(folder);
    if (!directory.existsSync()) {
      return <File>[];
    }

    try {
      if (_isStatusesFolderPath(folder)) {
        return directory
            .listSync(followLinks: false)
            .whereType<File>()
            .toList();
      }

      return directory
          .listSync(recursive: true, followLinks: false)
          .whereType<File>()
          .where((File file) => _isStatusesFolderPath(file.path))
          .toList();
    } catch (_) {
      return <File>[];
    }
  }

  MediaType? _resolveMediaType(String extension) {
    if (MediaType.image.extensions.contains(extension)) {
      return MediaType.image;
    }
    if (MediaType.video.extensions.contains(extension)) {
      return MediaType.video;
    }
    return null;
  }

  bool _isStatusesFolderPath(String path) {
    final String normalized = path.replaceAll('\\', '/').toLowerCase();
    return normalized.contains('/.statuses/') ||
        normalized.endsWith('/.statuses') ||
        normalized.contains('/statuses/') ||
        normalized.endsWith('/statuses');
  }
}
