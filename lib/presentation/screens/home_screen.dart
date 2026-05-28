import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/context_extensions.dart';
import '../../core/utils/snackbar_helper.dart';
import '../bloc/settings/settings_bloc.dart';
import '../bloc/settings/settings_event.dart';
import '../bloc/settings/settings_state.dart';
import '../bloc/status/status_bloc.dart';
import '../bloc/status/status_event.dart';
import '../bloc/status/status_state.dart';
import '../widgets/action_message_mapper.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/language_selector_sheet.dart';
import '../widgets/loading_shimmer_grid.dart';
import '../widgets/permission_denied_widget.dart';
import '../widgets/recent_saved_section.dart';
import '../widgets/status_app_bar.dart';
import '../widgets/status_grid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routeName = 'home';
  static const String routePath = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    context.read<StatusBloc>().add(const StatusesRequested());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<StatusBloc>().add(const StatusesRefreshed());
    }
  }

  Future<void> _onRefresh() async {
    context.read<StatusBloc>().add(const StatusesRefreshed());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<StatusBloc, StatusState>(
      listenWhen: (StatusState previous, StatusState current) =>
          previous.actionNonce != current.actionNonce,
      listener: (BuildContext context, StatusState state) {
        if (!(ModalRoute.of(context)?.isCurrent ?? false)) {
          return;
        }

        final String message = ActionMessageMapper.map(
          context,
          state.actionMessageKey,
        );
        if (state.actionSuccess == true) {
          SnackbarHelper.showSuccess(context, message);
        } else {
          SnackbarHelper.showError(context, message);
        }
      },
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: StatusAppBar(
            onLanguageTap: () => _showLanguageSheet(context),
            onThemeTap: () =>
                context.read<SettingsBloc>().add(const ThemeToggled()),
            onRefreshTap: () => context.read<StatusBloc>().add(
              const StatusesRequested(requestPermission: false),
            ),
          ),
          body: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: <Color>[
                  Theme.of(context).colorScheme.surface,
                  Theme.of(context).colorScheme.surfaceContainer,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: BlocBuilder<StatusBloc, StatusState>(
              builder: (BuildContext context, StatusState state) {
                if (state.viewStatus == StatusViewStatus.loading &&
                    state.images.isEmpty &&
                    state.videos.isEmpty) {
                  return const LoadingShimmerGrid();
                }

                if (state.viewStatus == StatusViewStatus.permissionDenied) {
                  return PermissionDeniedWidget(
                    isPermanentlyDenied: state.isPermanentlyDenied,
                    onGrant: () {
                      context.read<StatusBloc>().add(const StatusesRequested());
                    },
                    onOpenSettings: () => context.read<StatusBloc>().add(
                      const PermissionSettingsPressed(),
                    ),
                  );
                }

                if (state.viewStatus == StatusViewStatus.failure) {
                  return EmptyStateWidget(
                    title: context.l10n.somethingWentWrong,
                    subtitle: context.l10n.pullToRefresh,
                    icon: Icons.error_outline_rounded,
                  );
                }

                return Column(
                  children: <Widget>[
                    if (state.recentSaved.isNotEmpty) ...<Widget>[
                      const SizedBox(height: 6),
                      RecentSavedSection(items: state.recentSaved),
                    ],
                    TabBar(
                      tabs: <Widget>[
                        Tab(text: context.l10n.images),
                        Tab(text: context.l10n.videos),
                      ],
                    ),
                    Expanded(
                      child: TabBarView(
                        children: <Widget>[
                          StatusGrid(
                            items: state.images,
                            emptyTitle: context.l10n.noStatusesTitle,
                            emptySubtitle: context.l10n.imagesTabEmpty,
                            onRefresh: _onRefresh,
                          ),
                          StatusGrid(
                            items: state.videos,
                            emptyTitle: context.l10n.noStatusesTitle,
                            emptySubtitle: context.l10n.videosTabEmpty,
                            onRefresh: _onRefresh,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _showLanguageSheet(BuildContext context) {
    final SettingsState settingsState = context.read<SettingsBloc>().state;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: false,
      builder: (_) {
        return LanguageSelectorSheet(
          currentLanguageCode: settingsState.locale.languageCode,
          onLanguageSelected: (String code) {
            context.read<SettingsBloc>().add(LocaleChanged(code));
            Navigator.of(context).pop();
          },
        );
      },
    );
  }
}
