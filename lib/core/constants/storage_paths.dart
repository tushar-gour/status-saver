class StoragePaths {
  const StoragePaths._();

  static const String whatsAppStatuses =
      '/storage/emulated/0/Android/media/com.whatsapp/WhatsApp/Media/.Statuses';

  static const String whatsAppBusinessStatuses =
      '/storage/emulated/0/Android/media/com.whatsapp.w4b/WhatsApp Business/Media/.Statuses';

  static const List<String> defaultStatusFolders = [
    whatsAppStatuses,
    whatsAppBusinessStatuses,
  ];
}
