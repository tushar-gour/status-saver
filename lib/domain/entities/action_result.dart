class ActionResult {
  const ActionResult({
    required this.success,
    this.message,
    this.alreadyExists = false,
    this.savedPath,
  });

  final bool success;
  final String? message;
  final bool alreadyExists;
  final String? savedPath;
}
