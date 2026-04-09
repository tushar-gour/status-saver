import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/storage_paths.dart';
import '../../../core/enums/media_type.dart';
import '../../../domain/entities/status_media.dart';
import '../../models/status_media_model.dart';

class LocalActionResult {
  const LocalActionResult({
    required this.success,
    this.alreadyExists = false,
    this.path,
  });

  final bool success;
  final bool alreadyExists;
  final String? path;
}

class StatusLocalDataSource {
  const StatusLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  static const Set<String> _imageExtensions = {
    '.jpg',
    '.jpeg',
    '.png',
    '.webp',
  };

  static const Set<String> _videoExtensions = {'.mp4', '.3gp', '.mkv', '.webm'};

  List<String> getCustomFolders() {
    return _prefs.getStringList(AppConstants.prefCustomStatusFolders) ??
        <String>[];
  }

  Future<void> saveCustomFolder(String path) async {
    final String cleaned = path.trim();
    if (cleaned.isEmpty) {
      return;
    }

    final List<String> existing = getCustomFolders();
    if (existing.contains(cleaned)) {
      return;
    }

    final List<String> updated = [...existing, cleaned];
    await _prefs.setStringList(AppConstants.prefCustomStatusFolders, updated);
  }

  Future<List<StatusMediaModel>> fetchStatuses() async {
    final Set<String> folders = {
      ...StoragePaths.defaultStatusFolders,
      ...getCustomFolders(),
    };

    final Set<String> savedNames = _savedFileNames();
    final List<StatusMediaModel> statuses = <StatusMediaModel>[];

    for (final String folder in folders) {
      final Directory directory = Directory(folder);
      if (!directory.existsSync()) {
        continue;
      }

      final List<FileSystemEntity> entities = directory.listSync(
        followLinks: false,
      );
      for (final FileSystemEntity entity in entities) {
        if (entity is! File) {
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
            sourceFolder: folder,
            isSaved: savedNames.contains(name),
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

      final String extension = p.extension(entity.path).toLowerCase();
      final MediaType? mediaType = _resolveMediaType(extension);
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

  Future<LocalActionResult> saveToSavedFolder(StatusMedia media) async {
    final File source = File(media.path);
    if (!source.existsSync()) {
      return const LocalActionResult(success: false);
    }

    final Directory saveDir = Directory(AppConstants.androidSavedFolderPath);
    if (!saveDir.existsSync()) {
      saveDir.createSync(recursive: true);
    }

    final String fileName = p.basename(media.path);
    final String destinationPath = p.join(saveDir.path, fileName);
    final File destination = File(destinationPath);

    if (destination.existsSync()) {
      return LocalActionResult(
        success: true,
        alreadyExists: true,
        path: destination.path,
      );
    }

    source.copySync(destinationPath);
    return LocalActionResult(success: true, path: destination.path);
  }

  Future<LocalActionResult> deleteFromSavedFolder(StatusMedia media) async {
    final Directory saveDir = Directory(AppConstants.androidSavedFolderPath);
    if (!saveDir.existsSync()) {
      return const LocalActionResult(success: false);
    }

    final String fileName = p.basename(media.path);
    final String bySavedPath = p.join(saveDir.path, fileName);

    final List<String> candidates = <String>[media.path, bySavedPath];

    for (final String path in candidates) {
      final File file = File(path);
      if (!file.existsSync()) {
        continue;
      }

      file.deleteSync();
      return const LocalActionResult(success: true);
    }

    return const LocalActionResult(success: false);
  }

  Set<String> _savedFileNames() {
    final Directory saveDir = Directory(AppConstants.androidSavedFolderPath);
    if (!saveDir.existsSync()) {
      return <String>{};
    }

    final List<FileSystemEntity> entities = saveDir.listSync(
      followLinks: false,
    );
    return entities
        .whereType<File>()
        .map((File file) => p.basename(file.path))
        .toSet();
  }

  MediaType? _resolveMediaType(String extension) {
    if (_imageExtensions.contains(extension)) {
      return MediaType.image;
    }
    if (_videoExtensions.contains(extension)) {
      return MediaType.video;
    }
    return null;
  }
}
