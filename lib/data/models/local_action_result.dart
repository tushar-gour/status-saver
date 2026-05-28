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
