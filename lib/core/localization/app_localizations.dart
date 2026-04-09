import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const List<Locale> supportedLocales = [Locale('en'), Locale('hi')];

  static const List<LocalizationsDelegate<dynamic>> delegates = [
    AppLocalizationsDelegate(),
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static AppLocalizations of(BuildContext context) {
    final AppLocalizations? instance = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    return instance ?? AppLocalizations(const Locale('en'));
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appName': 'Status Saver',
      'splashMessage': 'Preparing your status library',
      'images': 'Images',
      'videos': 'Videos',
      'language': 'Language',
      'selectLanguage': 'Select your language',
      'english': 'English',
      'hindi': 'Hindi',
      'continue': 'Continue',
      'permissionTitle': 'Storage permission required',
      'permissionDescription': 'Allow access to load WhatsApp statuses.',
      'grantPermission': 'Grant permission',
      'openSettings': 'Open settings',
      'pickFolder': 'Pick folder',
      'noStatusesTitle': 'No statuses found',
      'noStatusesDescription': 'Open WhatsApp and view some statuses first.',
      'imagesTabEmpty': 'No image statuses available',
      'videosTabEmpty': 'No video statuses available',
      'pullToRefresh': 'Pull to refresh',
      'save': 'Save',
      'share': 'Share',
      'setStatus': 'Set status',
      'delete': 'Delete',
      'savedSuccess': 'Saved to gallery',
      'alreadySaved': 'Already saved',
      'saveFailed': 'Save failed',
      'shareSuccess': 'Shared successfully',
      'shareFailed': 'Share failed',
      'deleteSuccess': 'Deleted from saved folder',
      'deleteFailed': 'Delete failed',
      'recentSaved': 'Recent saved',
      'preview': 'Preview',
      'switchTheme': 'Switch theme',
      'themeDark': 'Dark mode',
      'themeLight': 'Light mode',
      'languageChanged': 'Language updated',
      'folderPicked': 'Folder added',
      'folderPickFailed': 'Folder select failed',
      'statusPermissionNeeded': 'Permission denied',
      'somethingWentWrong': 'Something went wrong',
      'whatsappShareHint': 'Open WhatsApp and choose Status',
      'refresh': 'Refresh',
      'savedTag': 'SAVED',
    },
    'hi': {
      'appName': 'स्टेटस सेवर',
      'splashMessage': 'स्टेटस लाइब्रेरी तैयार हो रही है',
      'images': 'इमेज',
      'videos': 'वीडियो',
      'language': 'भाषा',
      'selectLanguage': 'अपनी भाषा चुनें',
      'english': 'अंग्रेज़ी',
      'hindi': 'हिंदी',
      'continue': 'जारी रखें',
      'permissionTitle': 'स्टोरेज अनुमति आवश्यक',
      'permissionDescription': 'व्हाट्सऐप स्टेटस लोड करने के लिए अनुमति दें।',
      'grantPermission': 'अनुमति दें',
      'openSettings': 'सेटिंग खोलें',
      'pickFolder': 'फ़ोल्डर चुनें',
      'noStatusesTitle': 'कोई स्टेटस नहीं मिला',
      'noStatusesDescription': 'पहले व्हाट्सऐप में कुछ स्टेटस देखें।',
      'imagesTabEmpty': 'कोई इमेज स्टेटस उपलब्ध नहीं',
      'videosTabEmpty': 'कोई वीडियो स्टेटस उपलब्ध नहीं',
      'pullToRefresh': 'रीफ्रेश करने के लिए नीचे खींचें',
      'save': 'सेव',
      'share': 'शेयर',
      'setStatus': 'स्टेटस सेट करें',
      'delete': 'डिलीट',
      'savedSuccess': 'गैलरी में सेव हो गया',
      'alreadySaved': 'पहले से सेव है',
      'saveFailed': 'सेव विफल',
      'shareSuccess': 'सफलतापूर्वक शेयर हुआ',
      'shareFailed': 'शेयर विफल',
      'deleteSuccess': 'सेव्ड फ़ोल्डर से हटाया गया',
      'deleteFailed': 'डिलीट विफल',
      'recentSaved': 'हाल ही में सेव',
      'preview': 'पूर्वावलोकन',
      'switchTheme': 'थीम बदलें',
      'themeDark': 'डार्क मोड',
      'themeLight': 'लाइट मोड',
      'languageChanged': 'भाषा अपडेट हुई',
      'folderPicked': 'फ़ोल्डर जोड़ा गया',
      'folderPickFailed': 'फ़ोल्डर चयन विफल',
      'statusPermissionNeeded': 'अनुमति अस्वीकृत',
      'somethingWentWrong': 'कुछ गलत हुआ',
      'whatsappShareHint': 'व्हाट्सऐप खोलें और स्टेटस चुनें',
      'refresh': 'रीफ्रेश',
      'savedTag': 'सेव्ड',
    },
  };

  String _value(String key) {
    final String languageCode = Intl.canonicalizedLocale(locale.languageCode);
    return _localizedValues[languageCode]?[key] ??
        _localizedValues['en']![key]!;
  }

  String get appName => _value('appName');

  String get splashMessage => _value('splashMessage');

  String get images => _value('images');

  String get videos => _value('videos');

  String get language => _value('language');

  String get selectLanguage => _value('selectLanguage');

  String get english => _value('english');

  String get hindi => _value('hindi');

  String get continueLabel => _value('continue');

  String get permissionTitle => _value('permissionTitle');

  String get permissionDescription => _value('permissionDescription');

  String get grantPermission => _value('grantPermission');

  String get openSettings => _value('openSettings');

  String get pickFolder => _value('pickFolder');

  String get noStatusesTitle => _value('noStatusesTitle');

  String get noStatusesDescription => _value('noStatusesDescription');

  String get imagesTabEmpty => _value('imagesTabEmpty');

  String get videosTabEmpty => _value('videosTabEmpty');

  String get pullToRefresh => _value('pullToRefresh');

  String get save => _value('save');

  String get share => _value('share');

  String get setStatus => _value('setStatus');

  String get delete => _value('delete');

  String get savedSuccess => _value('savedSuccess');

  String get alreadySaved => _value('alreadySaved');

  String get saveFailed => _value('saveFailed');

  String get shareFailed => _value('shareFailed');

  String get shareSuccess => _value('shareSuccess');

  String get deleteSuccess => _value('deleteSuccess');

  String get deleteFailed => _value('deleteFailed');

  String get recentSaved => _value('recentSaved');

  String get preview => _value('preview');

  String get switchTheme => _value('switchTheme');

  String get themeDark => _value('themeDark');

  String get themeLight => _value('themeLight');

  String get languageChanged => _value('languageChanged');

  String get folderPicked => _value('folderPicked');

  String get folderPickFailed => _value('folderPickFailed');

  String get statusPermissionNeeded => _value('statusPermissionNeeded');

  String get somethingWentWrong => _value('somethingWentWrong');

  String get whatsappShareHint => _value('whatsappShareHint');

  String get refresh => _value('refresh');

  String get savedTag => _value('savedTag');
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales
        .map((Locale locale) => locale.languageCode)
        .contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) {
    return false;
  }
}
