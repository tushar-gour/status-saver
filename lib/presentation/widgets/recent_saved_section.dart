import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/context_extensions.dart';
import '../../domain/entities/status_media.dart';
import '../screens/preview_screen.dart';
import 'status_card.dart';

class RecentSavedSection extends StatelessWidget {
  const RecentSavedSection({super.key, required this.items});

  final List<StatusMedia> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
          child: Row(
            children: <Widget>[
              Text(
                context.l10n.recentSaved,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 136,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (BuildContext context, int index) =>
                const SizedBox(width: 10),
            itemBuilder: (BuildContext context, int index) {
              final StatusMedia media = items[index];
              return SizedBox(
                width: 106,
                child: StatusCard(
                  media: media,
                  compact: true,
                  onTap: () =>
                      context.push(PreviewScreen.routePath, extra: media),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
