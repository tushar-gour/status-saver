enum MediaType { image, video }

extension MediaTypeX on MediaType {
  bool get isImage => this == MediaType.image;
  bool get isVideo => this == MediaType.video;

  Set<String> get extensions {
    return switch (this) {
      MediaType.image => <String>{'.jpg', '.jpeg', '.png', '.webp', '.heic'},
      MediaType.video => <String>{'.mp4', '.3gp', '.mkv', '.webm', '.mov'},
    };
  }

  String get mimeType {
    return switch (this) {
      MediaType.image => 'image/*',
      MediaType.video => 'video/*',
    };
  }
}
