import 'package:flutter/material.dart';

import '../../core/utils/context_extensions.dart';

class StatusActionBar extends StatelessWidget {
  const StatusActionBar({
    super.key,
    required this.onSave,
    required this.onShare,
    required this.onSetStatus,
    required this.showDelete,
    this.onDelete,
  });

  final VoidCallback onSave;
  final VoidCallback onShare;
  final VoidCallback onSetStatus;
  final bool showDelete;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.95),
          boxShadow: <BoxShadow>[
            BoxShadow(
              blurRadius: 22,
              spreadRadius: 1,
              color: Colors.black.withValues(alpha: 0.14),
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            FilledButton.icon(
              onPressed: onSave,
              icon: const Icon(Icons.download_rounded),
              label: Text(context.l10n.save),
            ),
            OutlinedButton.icon(
              onPressed: onShare,
              icon: const Icon(Icons.ios_share_rounded),
              label: Text(context.l10n.share),
            ),
            OutlinedButton.icon(
              onPressed: onSetStatus,
              icon: const Icon(Icons.chat),
              label: Text(context.l10n.setStatus),
            ),
            if (showDelete)
              OutlinedButton.icon(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline_rounded),
                label: Text(context.l10n.delete),
              ),
          ],
        ),
      ),
    );
  }
}
