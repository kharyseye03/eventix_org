import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Pastille jaune-orange en dégradé qui porte une icône blanche.
class GradientIconBadge extends StatelessWidget {
  const GradientIconBadge({
    super.key,
    required this.icon,
    this.size = AppDimens.iconBadgeSmall,
    this.iconSize = AppDimens.iconSizeSmall,
    this.radius = AppDimens.radiusS,
    this.glow = false,
    this.colors = AppColors.iconGradient,
    this.glowColor = AppColors.glow,
  });

  /// Couleur du halo quand [glow] est actif.
  final Color glowColor;

  final IconData icon;
  final double size;
  final double iconSize;
  final double radius;

  /// true : halo orange sous la pastille (grande illustration d'un état vide).
  final bool glow;

  /// Couleurs du dégradé (une couleur répétée donne un aplat, ex. violet de l'heure).
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        boxShadow: glow
            ? [
                BoxShadow(
                  color: glowColor,
                  blurRadius: AppDimens.glowBlur,
                  offset: const Offset(0, AppDimens.glowOffsetY),
                ),
              ]
            : null,
      ),
      child: Icon(icon, size: iconSize, color: AppColors.onDark),
    );
  }
}
