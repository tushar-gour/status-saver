import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';

class ActionMessageMapper {
  const ActionMessageMapper._();

  static String map(BuildContext context, String? key) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return switch (key) {
      'saved_success' => l10n.savedSuccess,
      'already_saved' => l10n.alreadySaved,
      'save_failed' => l10n.saveFailed,
      'shared' => l10n.shareSuccess,
      'share_failed' => l10n.shareFailed,
      'deleted_success' => l10n.deleteSuccess,
      'delete_failed' => l10n.deleteFailed,
      'folder_added' => l10n.folderPicked,
      'folder_pick_failed' => l10n.folderPickFailed,
      'whatsapp_opened' => l10n.whatsappShareHint,
      _ => l10n.somethingWentWrong,
    };
  }
}
