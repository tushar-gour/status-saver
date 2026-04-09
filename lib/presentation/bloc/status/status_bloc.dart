import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/enums/media_type.dart';
import '../../../core/services/permission_service.dart';
import '../../../domain/entities/action_result.dart';
import '../../../domain/entities/status_media.dart';
import '../../../domain/usecases/delete_saved_status_usecase.dart';
import '../../../domain/usecases/get_recent_saved_usecase.dart';
import '../../../domain/usecases/get_statuses_usecase.dart';
import '../../../domain/usecases/save_status_usecase.dart';
import '../../../domain/usecases/select_status_folder_usecase.dart';
import '../../../domain/usecases/set_whatsapp_status_usecase.dart';
import '../../../domain/usecases/share_status_usecase.dart';
import 'status_event.dart';
import 'status_state.dart';

class StatusBloc extends Bloc<StatusEvent, StatusState> {
  StatusBloc({
    required PermissionService permissionService,
    required GetStatusesUseCase getStatusesUseCase,
    required GetRecentSavedUseCase getRecentSavedUseCase,
    required SaveStatusUseCase saveStatusUseCase,
    required DeleteSavedStatusUseCase deleteSavedStatusUseCase,
    required ShareStatusUseCase shareStatusUseCase,
    required SetWhatsAppStatusUseCase setWhatsAppStatusUseCase,
    required SelectStatusFolderUseCase selectStatusFolderUseCase,
  }) : _permissionService = permissionService,
       _getStatusesUseCase = getStatusesUseCase,
       _getRecentSavedUseCase = getRecentSavedUseCase,
       _saveStatusUseCase = saveStatusUseCase,
       _deleteSavedStatusUseCase = deleteSavedStatusUseCase,
       _shareStatusUseCase = shareStatusUseCase,
       _setWhatsAppStatusUseCase = setWhatsAppStatusUseCase,
       _selectStatusFolderUseCase = selectStatusFolderUseCase,
       super(const StatusState.initial()) {
    on<StatusesRequested>(_onStatusesRequested);
    on<StatusesRefreshed>(_onStatusesRefreshed);
    on<PickCustomFolderRequested>(_onPickCustomFolderRequested);
    on<SaveStatusPressed>(_onSaveStatusPressed);
    on<ShareStatusPressed>(_onShareStatusPressed);
    on<SetWhatsAppStatusPressed>(_onSetWhatsAppStatusPressed);
    on<DeleteSavedStatusPressed>(_onDeleteSavedStatusPressed);
    on<ActionMessageCleared>(_onActionMessageCleared);
  }

  final PermissionService _permissionService;
  final GetStatusesUseCase _getStatusesUseCase;
  final GetRecentSavedUseCase _getRecentSavedUseCase;
  final SaveStatusUseCase _saveStatusUseCase;
  final DeleteSavedStatusUseCase _deleteSavedStatusUseCase;
  final ShareStatusUseCase _shareStatusUseCase;
  final SetWhatsAppStatusUseCase _setWhatsAppStatusUseCase;
  final SelectStatusFolderUseCase _selectStatusFolderUseCase;

  Future<void> _onStatusesRequested(
    StatusesRequested event,
    Emitter<StatusState> emit,
  ) async {
    await _loadStatuses(emit, requestPermission: event.requestPermission);
  }

  Future<void> _onStatusesRefreshed(
    StatusesRefreshed event,
    Emitter<StatusState> emit,
  ) async {
    await _loadStatuses(emit, requestPermission: false);
  }

  Future<void> _loadStatuses(
    Emitter<StatusState> emit, {
    required bool requestPermission,
  }) async {
    emit(
      state.copyWith(viewStatus: StatusViewStatus.loading, clearError: true),
    );

    if (requestPermission) {
      final PermissionRequestResult permissionResult = await _permissionService
          .requestMediaPermissions();

      if (!permissionResult.granted) {
        emit(
          state.copyWith(
            viewStatus: StatusViewStatus.permissionDenied,
            isPermanentlyDenied: permissionResult.permanentlyDenied,
          ),
        );
        return;
      }
    }

    try {
      final List<StatusMedia> statuses = await _getStatusesUseCase();
      final List<StatusMedia> recentSaved = await _getRecentSavedUseCase();

      final List<StatusMedia> images = statuses
          .where((StatusMedia status) => status.mediaType == MediaType.image)
          .toList();
      final List<StatusMedia> videos = statuses
          .where((StatusMedia status) => status.mediaType == MediaType.video)
          .toList();

      emit(
        state.copyWith(
          viewStatus: StatusViewStatus.loaded,
          images: images,
          videos: videos,
          recentSaved: recentSaved,
          isPermanentlyDenied: false,
          clearError: true,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          viewStatus: StatusViewStatus.failure,
          errorMessage: 'load_failed',
        ),
      );
    }
  }

  Future<void> _onPickCustomFolderRequested(
    PickCustomFolderRequested event,
    Emitter<StatusState> emit,
  ) async {
    emit(state.copyWith(isActionLoading: true, clearAction: true));
    final ActionResult result = await _selectStatusFolderUseCase();
    emit(
      state.copyWith(
        isActionLoading: false,
        actionMessageKey: result.message,
        actionSuccess: result.success,
        actionNonce: state.actionNonce + 1,
      ),
    );

    if (result.success) {
      add(const StatusesRequested(requestPermission: false));
    }
  }

  Future<void> _onSaveStatusPressed(
    SaveStatusPressed event,
    Emitter<StatusState> emit,
  ) async {
    await _runAction(
      emit,
      () => _saveStatusUseCase(event.media),
      shouldReload: true,
    );
  }

  Future<void> _onShareStatusPressed(
    ShareStatusPressed event,
    Emitter<StatusState> emit,
  ) async {
    await _runAction(
      emit,
      () => _shareStatusUseCase(event.media),
      shouldReload: false,
    );
  }

  Future<void> _onSetWhatsAppStatusPressed(
    SetWhatsAppStatusPressed event,
    Emitter<StatusState> emit,
  ) async {
    await _runAction(
      emit,
      () => _setWhatsAppStatusUseCase(event.media),
      shouldReload: false,
    );
  }

  Future<void> _onDeleteSavedStatusPressed(
    DeleteSavedStatusPressed event,
    Emitter<StatusState> emit,
  ) async {
    await _runAction(
      emit,
      () => _deleteSavedStatusUseCase(event.media),
      shouldReload: true,
    );
  }

  Future<void> _runAction(
    Emitter<StatusState> emit,
    Future<ActionResult> Function() execute, {
    required bool shouldReload,
  }) async {
    emit(state.copyWith(isActionLoading: true, clearAction: true));

    final ActionResult result = await execute();

    emit(
      state.copyWith(
        isActionLoading: false,
        actionMessageKey: result.message,
        actionSuccess: result.success,
        actionNonce: state.actionNonce + 1,
      ),
    );

    if (shouldReload && result.success) {
      add(const StatusesRequested(requestPermission: false));
    }
  }

  void _onActionMessageCleared(
    ActionMessageCleared event,
    Emitter<StatusState> emit,
  ) {
    emit(state.copyWith(clearAction: true));
  }
}
