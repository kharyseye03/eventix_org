import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Écran affiché quand une route n'existe pas.
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key, required this.onBackHome});

  /// Fourni par le routeur : shared/ ne connaît pas les routes.
  final VoidCallback onBackHome;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimens.screenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                AppStrings.notFoundTitle,
                style: AppTextStyles.headline,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimens.spaceS),
              const Text(
                AppStrings.notFoundMessage,
                style: AppTextStyles.body,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimens.spaceL),
              FilledButton(
                onPressed: onBackHome,
                child: const Text(AppStrings.backHome),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
