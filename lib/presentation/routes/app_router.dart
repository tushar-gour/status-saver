import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/status_media.dart';
import '../screens/home_screen.dart';
import '../screens/language_selection_screen.dart';
import '../screens/preview_screen.dart';
import '../screens/splash_screen.dart';

class AppRouter {
  AppRouter()
    : config = GoRouter(
        initialLocation: SplashScreen.routePath,
        routes: <RouteBase>[
          GoRoute(
            path: SplashScreen.routePath,
            name: SplashScreen.routeName,
            builder: (BuildContext context, GoRouterState state) =>
                const SplashScreen(),
          ),
          GoRoute(
            path: LanguageSelectionScreen.routePath,
            name: LanguageSelectionScreen.routeName,
            builder: (BuildContext context, GoRouterState state) =>
                const LanguageSelectionScreen(),
          ),
          GoRoute(
            path: HomeScreen.routePath,
            name: HomeScreen.routeName,
            builder: (BuildContext context, GoRouterState state) =>
                const HomeScreen(),
          ),
          GoRoute(
            path: PreviewScreen.routePath,
            name: PreviewScreen.routeName,
            builder: (BuildContext context, GoRouterState state) {
              final StatusMedia media = state.extra as StatusMedia;
              return PreviewScreen(media: media);
            },
          ),
        ],
        errorBuilder: (BuildContext context, GoRouterState state) =>
            const Scaffold(body: Center(child: Text('Route not found'))),
      );

  final GoRouter config;
}
