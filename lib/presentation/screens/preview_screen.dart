import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

import '../../core/enums/media_type.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../domain/entities/status_media.dart';
import '../bloc/status/status_bloc.dart';
import '../bloc/status/status_event.dart';
import '../bloc/status/status_state.dart';
import '../widgets/action_message_mapper.dart';
import '../widgets/status_action_bar.dart';

class PreviewScreen extends StatefulWidget {
  const PreviewScreen({super.key, required this.media});

  static const String routeName = 'preview';
  static const String routePath = '/preview';

  final StatusMedia media;

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  VideoPlayerController? _controller;
  bool _isVideoReady = false;
  late bool _showDelete;

  @override
  void initState() {
    super.initState();
    _showDelete = widget.media.isSaved;
    if (widget.media.mediaType == MediaType.video) {
      _initializeVideo();
    }
  }

  Future<void> _initializeVideo() async {
    _controller = VideoPlayerController.file(File(widget.media.path));
    await _controller!.initialize();
    await _controller!.setLooping(true);
    if (mounted) {
      setState(() {
        _isVideoReady = true;
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<StatusBloc, StatusState>(
      listenWhen: (StatusState previous, StatusState current) =>
          previous.actionNonce != current.actionNonce,
      listener: (BuildContext context, StatusState state) {
        final String message = ActionMessageMapper.map(
          context,
          state.actionMessageKey,
        );

        if (state.actionSuccess == true) {
          SnackbarHelper.showSuccess(context, message);
        } else {
          SnackbarHelper.showError(context, message);
        }

        if (state.actionMessageKey == 'saved_success' ||
            state.actionMessageKey == 'already_saved') {
          setState(() {
            _showDelete = true;
          });
        }

        if (state.actionMessageKey == 'deleted_success') {
          setState(() {
            _showDelete = false;
          });
          if (widget.media.isSaved) {
            context.pop();
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(context.l10n.preview)),
        body: Stack(
          children: <Widget>[
            Positioned.fill(
              child: widget.media.mediaType == MediaType.image
                  ? Hero(
                      tag: widget.media.path,
                      child: InteractiveViewer(
                        minScale: 1,
                        maxScale: 3,
                        child: Image.file(
                          File(widget.media.path),
                          fit: BoxFit.contain,
                        ),
                      ),
                    )
                  : _buildVideoPreview(context),
            ),
            if (_controller != null && _isVideoReady)
              Positioned(
                right: 20,
                bottom: 20,
                child: FloatingActionButton.small(
                  onPressed: () {
                    if (_controller!.value.isPlaying) {
                      _controller!.pause();
                    } else {
                      _controller!.play();
                    }
                    setState(() {});
                  },
                  child: Icon(
                    _controller!.value.isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                  ),
                ),
              ),
          ],
        ),
        bottomNavigationBar: StatusActionBar(
          onSave: () =>
              context.read<StatusBloc>().add(SaveStatusPressed(widget.media)),
          onShare: () =>
              context.read<StatusBloc>().add(ShareStatusPressed(widget.media)),
          onSetStatus: () => context.read<StatusBloc>().add(
            SetWhatsAppStatusPressed(widget.media),
          ),
          showDelete: _showDelete,
          onDelete: () => context.read<StatusBloc>().add(
            DeleteSavedStatusPressed(widget.media),
          ),
        ),
      ),
    );
  }

  Widget _buildVideoPreview(BuildContext context) {
    if (!_isVideoReady || _controller == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Center(
      child: Hero(
        tag: widget.media.path,
        child: AspectRatio(
          aspectRatio: _controller!.value.aspectRatio,
          child: VideoPlayer(_controller!),
        ),
      ),
    );
  }
}
