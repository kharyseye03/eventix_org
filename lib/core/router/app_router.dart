import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../shared/widgets/app_logo.dart';
import '../../shared/widgets/not_found_screen.dart';

/// Chemins de toutes les routes de l'app.
abstract final class AppRoutes {
  static const String home = '/';
}

/// Routeur unique de l'app.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      // shortcut: simple logo centré tant qu'aucun écran n'existe,
      // à remplacer par l'écran de connexion à l'étape suivante
      builder: (context, state) =>
          const Scaffold(body: Center(child: AppLogo())),
    ),
  ],
  errorBuilder: (context, state) =>
      NotFoundScreen(onBackHome: () => context.go(AppRoutes.home)),
);
