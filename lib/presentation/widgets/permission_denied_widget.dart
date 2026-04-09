import 'package:flutter/material.dart';

import '../../core/utils/context_extensions.dart';

class PermissionDeniedWidget extends StatelessWidget {
  const PermissionDeniedWidget({
    super.key,
    required this.isPermanentlyDenied,
    required this.onGrant,
    required this.onOpenSettings,
    required this.onPickFolder,
  });

  final bool isPermanentlyDenied;
  final VoidCallback onGrant;
  final VoidCallback onOpenSettings;
  final VoidCallback onPickFolder;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.folder_off_rounded,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 14),
            Text(
              context.l10n.permissionTitle,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.permissionDescription,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: <Widget>[
                FilledButton.icon(
                  onPressed: isPermanentlyDenied ? onOpenSettings : onGrant,
                  icon: const Icon(Icons.lock_open_rounded),
                  label: Text(
                    isPermanentlyDenied
                        ? context.l10n.openSettings
                        : context.l10n.grantPermission,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: onPickFolder,
                  icon: const Icon(Icons.folder_copy_outlined),
                  label: Text(context.l10n.pickFolder),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
