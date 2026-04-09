import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'core/localization/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'presentation/bloc/settings/settings_bloc.dart';
import 'presentation/bloc/settings/settings_event.dart';
import 'presentation/bloc/settings/settings_state.dart';
import 'presentation/bloc/status/status_bloc.dart';
import 'presentation/routes/app_router.dart';

class StatusSaverApp extends StatefulWidget {
  const StatusSaverApp({super.key, required this.dependencies});

  final AppDependencies dependencies;

  @override
  State<StatusSaverApp> createState() => _StatusSaverAppState();
}

class _StatusSaverAppState extends State<StatusSaverApp> {
  late final SettingsBloc _settingsBloc;
  late final StatusBloc _statusBloc;
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _settingsBloc = SettingsBloc(
      getAppSettingsUseCase: widget.dependencies.getAppSettingsUseCase,
      updateLocaleUseCase: widget.dependencies.updateLocaleUseCase,
      toggleThemeUseCase: widget.dependencies.toggleThemeUseCase,
    )..add(const SettingsStarted());

    _statusBloc = StatusBloc(
      permissionService: widget.dependencies.permissionService,
      getStatusesUseCase: widget.dependencies.getStatusesUseCase,
      getRecentSavedUseCase: widget.dependencies.getRecentSavedUseCase,
      saveStatusUseCase: widget.dependencies.saveStatusUseCase,
      deleteSavedStatusUseCase: widget.dependencies.deleteSavedStatusUseCase,
      shareStatusUseCase: widget.dependencies.shareStatusUseCase,
      setWhatsAppStatusUseCase: widget.dependencies.setWhatsAppStatusUseCase,
      selectStatusFolderUseCase: widget.dependencies.selectStatusFolderUseCase,
    );

    _appRouter = AppRouter();
  }

  @override
  void dispose() {
    _settingsBloc.close();
    _statusBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SettingsBloc>.value(value: _settingsBloc),
        BlocProvider<StatusBloc>.value(value: _statusBloc),
      ],
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          return MaterialApp.router(
            title: 'Status Saver',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: state.themeMode,
            locale: state.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.delegates,
            routerConfig: _appRouter.config,
          );
        },
      ),
    );
  }
}
