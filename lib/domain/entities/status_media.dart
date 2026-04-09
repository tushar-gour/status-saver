import 'package:equatable/equatable.dart';

import '../../core/enums/media_type.dart';

class StatusMedia extends Equatable {
  const StatusMedia({
    required this.path,
    required this.name,
    required this.mediaType,
    required this.modifiedAt,
    required this.sizeBytes,
    required this.sourceFolder,
    this.isSaved = false,
  });

  final String path;
  final String name;
  final MediaType mediaType;
  final DateTime modifiedAt;
  final int sizeBytes;
  final String sourceFolder;
  final bool isSaved;

  StatusMedia copyWith({
    String? path,
    String? name,
    MediaType? mediaType,
    DateTime? modifiedAt,
    int? sizeBytes,
    String? sourceFolder,
    bool? isSaved,
  }) {
    return StatusMedia(
      path: path ?? this.path,
      name: name ?? this.name,
      mediaType: mediaType ?? this.mediaType,
      modifiedAt: modifiedAt ?? this.modifiedAt,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      sourceFolder: sourceFolder ?? this.sourceFolder,
      isSaved: isSaved ?? this.isSaved,
    );
  }

  @override
  List<Object?> get props => [
    path,
    name,
    mediaType,
    modifiedAt,
    sizeBytes,
    sourceFolder,
    isSaved,
  ];
}
