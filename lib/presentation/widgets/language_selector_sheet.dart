import 'package:flutter/material.dart';

import '../../core/utils/context_extensions.dart';

class LanguageSelectorSheet extends StatelessWidget {
  const LanguageSelectorSheet({
    super.key,
    required this.currentLanguageCode,
    required this.onLanguageSelected,
  });

  final String currentLanguageCode;
  final ValueChanged<String> onLanguageSelected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.outline.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: Icon(
                currentLanguageCode == 'en'
                    ? Icons.check_circle
                    : Icons.circle_outlined,
              ),
              title: Text(context.l10n.english),
              onTap: () => onLanguageSelected('en'),
            ),
            ListTile(
              leading: Icon(
                currentLanguageCode == 'hi'
                    ? Icons.check_circle
                    : Icons.circle_outlined,
              ),
              title: Text(context.l10n.hindi),
              onTap: () => onLanguageSelected('hi'),
            ),
          ],
        ),
      ),
    );
  }
}
