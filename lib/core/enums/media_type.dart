enum MediaType { image, video }

extension MediaTypeX on MediaType {
  bool get isImage => this == MediaType.image;
  bool get isVideo => this == MediaType.video;

  String get mimeType {
    return switch (this) {
      MediaType.image => 'image/*',
      MediaType.video => 'video/*',
    };
  }
}
