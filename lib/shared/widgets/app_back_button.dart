import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'gradient_icon_badge.dart';

/// Bouton retour : chevron blanc sur pastille dégradée.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppStrings.back,
      onPressed: onPressed,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      icon: const GradientIconBadge(
        icon: Icons.chevron_left_rounded,
        size: AppDimens.backButton,
        iconSize: AppDimens.iconSize,
      ),
    );
  }
}
