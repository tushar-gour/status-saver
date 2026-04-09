import 'package:equatable/equatable.dart';

import '../../../domain/entities/status_media.dart';

enum StatusViewStatus { initial, loading, loaded, permissionDenied, failure }

class StatusState extends Equatable {
  const StatusState({
    required this.viewStatus,
    required this.images,
    required this.videos,
    required this.recentSaved,
    required this.isPermanentlyDenied,
    required this.isActionLoading,
    required this.actionNonce,
    this.errorMessage,
    this.actionMessageKey,
    this.actionSuccess,
  });

  const StatusState.initial()
    : viewStatus = StatusViewStatus.initial,
      images = const <StatusMedia>[],
      videos = const <StatusMedia>[],
      recentSaved = const <StatusMedia>[],
      isPermanentlyDenied = false,
      isActionLoading = false,
      actionNonce = 0,
      errorMessage = null,
      actionMessageKey = null,
      actionSuccess = null;

  final StatusViewStatus viewStatus;
  final List<StatusMedia> images;
  final List<StatusMedia> videos;
  final List<StatusMedia> recentSaved;
  final bool isPermanentlyDenied;
  final bool isActionLoading;
  final String? errorMessage;
  final String? actionMessageKey;
  final bool? actionSuccess;
  final int actionNonce;

  StatusState copyWith({
    StatusViewStatus? viewStatus,
    List<StatusMedia>? images,
    List<StatusMedia>? videos,
    List<StatusMedia>? recentSaved,
    bool? isPermanentlyDenied,
    bool? isActionLoading,
    String? errorMessage,
    String? actionMessageKey,
    bool? actionSuccess,
    int? actionNonce,
    bool clearError = false,
    bool clearAction = false,
  }) {
    return StatusState(
      viewStatus: viewStatus ?? this.viewStatus,
      images: images ?? this.images,
      videos: videos ?? this.videos,
      recentSaved: recentSaved ?? this.recentSaved,
      isPermanentlyDenied: isPermanentlyDenied ?? this.isPermanentlyDenied,
      isActionLoading: isActionLoading ?? this.isActionLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      actionMessageKey: clearAction
          ? null
          : actionMessageKey ?? this.actionMessageKey,
      actionSuccess: clearAction ? null : actionSuccess ?? this.actionSuccess,
      actionNonce: actionNonce ?? this.actionNonce,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    viewStatus,
    images,
    videos,
    recentSaved,
    isPermanentlyDenied,
    isActionLoading,
    errorMessage,
    actionMessageKey,
    actionSuccess,
    actionNonce,
  ];
}
