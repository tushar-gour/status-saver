import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../../core/enums/media_type.dart';
import '../../core/utils/context_extensions.dart';
import '../../domain/entities/status_media.dart';

class StatusCard extends StatefulWidget {
  const StatusCard({
    super.key,
    required this.media,
    required this.onTap,
    this.compact = false,
  });

  final StatusMedia media;
  final VoidCallback onTap;
  final bool compact;

  @override
  State<StatusCard> createState() => _StatusCardState();
}

class _StatusCardState extends State<StatusCard> {
  Future<String?>? _thumbnailFuture;

  @override
  void initState() {
    super.initState();
    if (widget.media.mediaType == MediaType.video) {
      _thumbnailFuture = VideoThumbnail.thumbnailFile(
        video: widget.media.path,
        imageFormat: ImageFormat.JPEG,
        quality: 70,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double radius = widget.compact ? 16 : 20;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.95, end: 1),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      builder: (_, double scale, Widget? child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
        child: InkWell(
          onTap: widget.onTap,
          child: Stack(
            children: <Widget>[
              Positioned.fill(
                child: Hero(tag: widget.media.path, child: _buildPreview()),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: <Color>[
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.45),
                      ],
                    ),
                  ),
                ),
              ),
              if (widget.media.mediaType == MediaType.video)
                const Positioned(
                  top: 10,
                  right: 10,
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Color(0x9F000000),
                    child: Icon(Icons.play_arrow_rounded, color: Colors.white),
                  ),
                ),
              if (widget.media.isSaved)
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: Colors.green.shade600,
                    ),
                    child: Text(
                      context.l10n.savedTag,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              Positioned(
                left: 10,
                right: 10,
                bottom: 10,
                child: Text(
                  widget.media.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPreview() {
    if (widget.media.mediaType == MediaType.image) {
      return Image.file(
        File(widget.media.path),
        fit: BoxFit.cover,
        errorBuilder:
            (BuildContext context, Object error, StackTrace? stackTrace) =>
                const ColoredBox(
                  color: Color(0xFF263238),
                  child: Icon(
                    Icons.broken_image_rounded,
                    color: Colors.white70,
                  ),
                ),
      );
    }

    return FutureBuilder<String?>(
      future: _thumbnailFuture,
      builder: (BuildContext context, AsyncSnapshot<String?> snapshot) {
        final String? path = snapshot.data;
        if (path == null || path.isEmpty) {
          return const ColoredBox(
            color: Color(0xFF263238),
            child: Icon(Icons.videocam_off_rounded, color: Colors.white70),
          );
        }

        return Image.file(
          File(path),
          fit: BoxFit.cover,
          errorBuilder:
              (BuildContext context, Object error, StackTrace? stackTrace) =>
                  const ColoredBox(
                    color: Color(0xFF263238),
                    child: Icon(
                      Icons.videocam_off_rounded,
                      color: Colors.white70,
                    ),
                  ),
        );
      },
    );
  }
}
