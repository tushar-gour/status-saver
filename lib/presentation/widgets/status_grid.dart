import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/status_media.dart';
import '../screens/preview_screen.dart';
import 'empty_state_widget.dart';
import 'status_card.dart';

class StatusGrid extends StatelessWidget {
  const StatusGrid({
    super.key,
    required this.items,
    required this.emptyTitle,
    required this.emptySubtitle,
    required this.onRefresh,
  });

  final List<StatusMedia> items;
  final String emptyTitle;
  final String emptySubtitle;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: <Widget>[
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.66,
              child: EmptyStateWidget(
                title: emptyTitle,
                subtitle: emptySubtitle,
                icon: Icons.hourglass_empty_rounded,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        physics: const AlwaysScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: MediaQuery.sizeOf(context).width >= 600 ? 3 : 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.76,
        ),
        itemCount: items.length,
        itemBuilder: (_, int index) {
          final StatusMedia media = items[index];
          return StatusCard(
            media: media,
            onTap: () => context.push(PreviewScreen.routePath, extra: media),
          );
        },
      ),
    );
  }
}
