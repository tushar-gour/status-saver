import 'package:flutter/material.dart';

import '../../core/utils/context_extensions.dart';

class StatusAppBar extends StatelessWidget implements PreferredSizeWidget {
  const StatusAppBar({
    super.key,
    required this.onLanguageTap,
    required this.onThemeTap,
    required this.onRefreshTap,
  });

  final VoidCallback onLanguageTap;
  final VoidCallback onThemeTap;
  final VoidCallback onRefreshTap;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        context.l10n.appName,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      actions: <Widget>[
        IconButton(
          onPressed: onLanguageTap,
          tooltip: context.l10n.language,
          icon: const Icon(Icons.translate_rounded),
        ),
        IconButton(
          onPressed: onThemeTap,
          tooltip: context.l10n.switchTheme,
          icon: const Icon(Icons.brightness_6_rounded),
        ),
        IconButton(
          onPressed: onRefreshTap,
          tooltip: context.l10n.refresh,
          icon: const Icon(Icons.refresh_rounded),
        ),
        const SizedBox(width: 4),
      ],
    );
  }
}
