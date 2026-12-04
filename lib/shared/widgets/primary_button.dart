import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'gradient_icon_badge.dart';

/// Bouton plein : libellé à gauche, icône en pastille dégradée.
/// [onPressed] à null : bouton atténué (formulaire incomplet).
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.arrow_forward_rounded,
    this.iconFirst = false,
    this.dark = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData icon;

  /// true : la pastille passe devant le libellé (« + Ajouter un événement »).
  final bool iconFirst;

  /// true : variante noire pour l'action secondaire d'un écran.
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final badge = GradientIconBadge(icon: icon);
    final text = Text(label);

    return FilledButton(
      onPressed: onPressed,
      style: dark
          ? FilledButton.styleFrom(
              backgroundColor: AppColors.dark,
              foregroundColor: AppColors.onDark,
            )
          : null,
      child: Row(
        children: iconFirst
            ? [
                badge,
                const SizedBox(width: AppDimens.spaceM),
                Expanded(child: text),
              ]
            : [Expanded(child: text), badge],
      ),
    );
  }
}
