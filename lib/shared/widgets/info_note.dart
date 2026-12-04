import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Encart d'information (fond jaune pâle par défaut) : pastille d'icône, titre et texte.
class InfoNote extends StatelessWidget {
  const InfoNote({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.iconColor = AppColors.secure,
    this.background = AppColors.primarySurface,
  });

  final IconData icon;
  final String title;
  final String message;
  final Color iconColor;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppDimens.noteIconBox,
            height: AppDimens.noteIconBox,
            decoration: BoxDecoration(
              color: iconColor,
              borderRadius: BorderRadius.circular(AppDimens.radiusS),
            ),
            child: Icon(
              icon,
              size: AppDimens.iconSizeSmall,
              color: AppColors.onDark,
            ),
          ),
          const SizedBox(width: AppDimens.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.bodyStrong),
                const SizedBox(height: AppDimens.spaceXs),
                Text(message, style: AppTextStyles.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
