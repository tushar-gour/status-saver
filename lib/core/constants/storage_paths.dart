class StoragePaths {
  const StoragePaths._();

  static const String whatsAppStatuses =
      '/storage/emulated/0/Android/media/com.whatsapp/Media/.Statuses';

  static const String whatsAppStatusesNested =
      '/storage/emulated/0/Android/media/com.whatsapp/WhatsApp/Media/.Statuses';

  static const String whatsAppBusinessStatuses =
      '/storage/emulated/0/Android/media/com.whatsapp.w4b/Media/.Statuses';

  static const String whatsAppBusinessStatusesNested =
      '/storage/emulated/0/Android/media/com.whatsapp.w4b/WhatsApp Business/Media/.Statuses';

  static const String legacyWhatsAppStatuses =
      '/storage/emulated/0/WhatsApp/Media/.Statuses';

  static const String legacyWhatsAppBusinessStatuses =
      '/storage/emulated/0/WhatsApp Business/Media/.Statuses';

  static const List<String> defaultStatusFolders = [
    whatsAppStatuses,
    whatsAppBusinessStatuses,
    whatsAppStatusesNested,
    whatsAppBusinessStatusesNested,
    legacyWhatsAppStatuses,
    legacyWhatsAppBusinessStatuses,
  ];
}
