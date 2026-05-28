import 'package:equatable/equatable.dart';

import '../../../domain/entities/status_media.dart';

sealed class StatusEvent extends Equatable {
  const StatusEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class StatusesRequested extends StatusEvent {
  const StatusesRequested({this.requestPermission = true});

  final bool requestPermission;

  @override
  List<Object?> get props => <Object?>[requestPermission];
}

class StatusesRefreshed extends StatusEvent {
  const StatusesRefreshed();
}

class PermissionSettingsPressed extends StatusEvent {
  const PermissionSettingsPressed();
}

class SaveStatusPressed extends StatusEvent {
  const SaveStatusPressed(this.media);

  final StatusMedia media;

  @override
  List<Object?> get props => <Object?>[media];
}

class ShareStatusPressed extends StatusEvent {
  const ShareStatusPressed(this.media);

  final StatusMedia media;

  @override
  List<Object?> get props => <Object?>[media];
}

class SetWhatsAppStatusPressed extends StatusEvent {
  const SetWhatsAppStatusPressed(this.media);

  final StatusMedia media;

  @override
  List<Object?> get props => <Object?>[media];
}

class DeleteSavedStatusPressed extends StatusEvent {
  const DeleteSavedStatusPressed(this.media);

  final StatusMedia media;

  @override
  List<Object?> get props => <Object?>[media];
}

class ActionMessageCleared extends StatusEvent {
  const ActionMessageCleared();
}
