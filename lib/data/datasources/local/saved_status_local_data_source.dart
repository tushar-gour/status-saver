import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:photo_manager/photo_manager.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/enums/media_type.dart';
import '../../../domain/entities/status_media.dart';
import '../../models/local_action_result.dart';
import '../../models/status_media_model.dart';

class SavedStatusLocalDataSource {
  const SavedStatusLocalDataSource();

  Future<Set<String>> getSavedFileNames() async {
    final Directory directory = Directory(AppConstants.androidSavedFolderPath);
    if (!directory.existsSync()) {
      return <String>{};
    }

    return directory
        .listSync(followLinks: false)
        .whereType<File>()
        .map((File file) => p.basename(file.path))
        .toSet();
  }

  Future<List<StatusMediaModel>> fetchRecentSaved({int limit = 10}) async {
    final Directory directory = Directory(AppConstants.androidSavedFolderPath);
    if (!directory.existsSync()) {
      return <StatusMediaModel>[];
    }

    final List<StatusMediaModel> saved = <StatusMediaModel>[];
    final List<FileSystemEntity> entities = directory.listSync(
      followLinks: false,
    );

    for (final FileSystemEntity entity in entities) {
      if (entity is! File) {
        continue;
      }

      final MediaType? mediaType = _resolveMediaType(entity.path);
      if (mediaType == null) {
        continue;
      }

      final FileStat stat = entity.statSync();
      saved.add(
        StatusMediaModel(
          path: entity.path,
          name: p.basename(entity.path),
          mediaType: mediaType,
          modifiedAt: stat.modified,
          sizeBytes: stat.size,
          sourceFolder: AppConstants.androidSavedFolderPath,
          isSaved: true,
        ),
      );
    }

    saved.sort(
      (StatusMediaModel a, StatusMediaModel b) =>
          b.modifiedAt.compareTo(a.modifiedAt),
    );
    return saved.take(limit).toList();
  }

  Future<LocalActionResult> save(StatusMedia media) async {
    final File source = File(media.path);
    if (!source.existsSync()) {
      return const LocalActionResult(success: false);
    }

    final String fileName = p.basename(media.path);
    final String destinationPath = p.join(
      AppConstants.androidSavedFolderPath,
      fileName,
    );

    if (File(destinationPath).existsSync()) {
      return LocalActionResult(
        success: true,
        alreadyExists: true,
        path: destinationPath,
      );
    }

    await _saveToMediaStore(source, media.mediaType, fileName);
    return LocalActionResult(success: true, path: destinationPath);
  }

  Future<LocalActionResult> delete(StatusMedia media) async {
    final String savedPath = p.join(
      AppConstants.androidSavedFolderPath,
      p.basename(media.path),
    );
    final List<String> candidates = <String>[
      if (_isSavedFolderPath(media.path)) media.path,
      savedPath,
    ];

    for (final String path in candidates) {
      final File file = File(path);
      if (!file.existsSync()) {
        continue;
      }

      await file.delete();
      await PhotoManager.editor.android.removeAllNoExistsAsset();
      return const LocalActionResult(success: true);
    }

    return const LocalActionResult(success: false);
  }

  Future<void> _saveToMediaStore(
    File source,
    MediaType mediaType,
    String fileName,
  ) async {
    if (mediaType.isImage) {
      await PhotoManager.editor.saveImageWithPath(
        source.path,
        title: fileName,
        relativePath: AppConstants.galleryRelativePath,
      );
      return;
    }

    await PhotoManager.editor.saveVideo(
      source,
      title: fileName,
      relativePath: AppConstants.galleryRelativePath,
    );
  }

  MediaType? _resolveMediaType(String path) {
    final String extension = p.extension(path).toLowerCase();
    if (MediaType.image.extensions.contains(extension)) {
      return MediaType.image;
    }
    if (MediaType.video.extensions.contains(extension)) {
      return MediaType.video;
    }
    return null;
  }

  bool _isSavedFolderPath(String path) {
    final String normalizedPath = path.replaceAll('\\', '/').toLowerCase();
    final String normalizedFolder = AppConstants.androidSavedFolderPath
        .replaceAll('\\', '/')
        .toLowerCase();

    return normalizedPath.startsWith('$normalizedFolder/');
  }
}
