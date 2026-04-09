import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionRequestResult {
  const PermissionRequestResult({
    required this.granted,
    required this.permanentlyDenied,
  });

  final bool granted;
  final bool permanentlyDenied;
}

class PermissionService {
  PermissionService({required DeviceInfoPlugin deviceInfoPlugin})
    : _deviceInfoPlugin = deviceInfoPlugin;

  final DeviceInfoPlugin _deviceInfoPlugin;

  Future<PermissionRequestResult> requestMediaPermissions() async {
    if (!Platform.isAndroid) {
      return const PermissionRequestResult(
        granted: true,
        permanentlyDenied: false,
      );
    }

    final AndroidDeviceInfo deviceInfo = await _deviceInfoPlugin.androidInfo;
    final int sdkInt = deviceInfo.version.sdkInt;

    final List<Permission> permissions;
    if (sdkInt >= 33) {
      permissions = [Permission.photos, Permission.videos];
    } else {
      permissions = [Permission.storage];
    }

    final Map<Permission, PermissionStatus> statusMap = await permissions
        .request();
    final bool granted = statusMap.values.every(
      (PermissionStatus status) => status.isGranted || status.isLimited,
    );
    final bool permanentlyDenied = statusMap.values.any(
      (PermissionStatus status) => status.isPermanentlyDenied,
    );

    return PermissionRequestResult(
      granted: granted,
      permanentlyDenied: permanentlyDenied,
    );
  }

  Future<void> openSettings() async {
    await openAppSettings();
  }
}
