# Status Saver

Production-ready Flutter Android app for saving WhatsApp image and video statuses to `DCIM/StatusSaver`.

## Stack

- Flutter, Dart
- Bloc state management
- go_router navigation
- SharedPreferences settings
- permission_handler permissions
- photo_manager gallery writes
- share_plus sharing
- video_player previews
- intl localization

## Architecture

```txt
lib/
├── core/
├── data/
├── domain/
└── presentation/
```

## Android Permissions

The app requests media permissions by Android version:

- Android 13+: `READ_MEDIA_IMAGES`, `READ_MEDIA_VIDEO`
- Android 10-12: `READ_EXTERNAL_STORAGE`
- Android 10 legacy support: `requestLegacyExternalStorage`

No folder picker or broad storage access is used.

## Release Signing

Create `android/key.properties` from `android/key.properties.example`.

```properties
storePassword=your-password
keyPassword=your-password
keyAlias=status-saver
storeFile=../release/status-saver.jks
```

Keep keystore files outside Git.

## Validation

```bash
flutter pub get
dart format .
flutter analyze
flutter test
flutter build appbundle --release
```
