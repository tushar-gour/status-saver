import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/utils/context_extensions.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../domain/entities/status_media.dart';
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
import '../widgets/status_app_bar.dart';
import '../widgets/status_card.dart';
import 'preview_screen.dart';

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
                    onOpenSettings: () => openAppSettings(),
                    onPickFolder: () {
                      context.read<StatusBloc>().add(
                        const PickCustomFolderRequested(),
                      );
                    },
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
                      _RecentSavedSection(items: state.recentSaved),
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
                          _StatusGrid(
                            items: state.images,
                            emptyTitle: context.l10n.noStatusesTitle,
                            emptySubtitle: context.l10n.imagesTabEmpty,
                            onRefresh: _onRefresh,
                          ),
                          _StatusGrid(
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

class _RecentSavedSection extends StatelessWidget {
  const _RecentSavedSection({required this.items});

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

class _StatusGrid extends StatelessWidget {
  const _StatusGrid({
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
              height: MediaQuery.of(context).size.height * 0.58,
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
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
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
