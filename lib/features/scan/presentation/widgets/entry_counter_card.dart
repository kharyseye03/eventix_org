import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/count_formatter.dart';

/// Compteur d'entrées : scannés sur payés, et billets restant à scanner.
class EntryCounterCard extends StatelessWidget {
  const EntryCounterCard({
    super.key,
    required this.entries,
    required this.total,
    required this.gate,
  });

  final int entries;
  final int total;

  /// Nom de la porte contrôlée (« Entrée principale »).
  final String gate;

  @override
  Widget build(BuildContext context) {
    final remaining = (total - entries).clamp(0, total);

    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('$entries', style: AppTextStyles.counter),
          const SizedBox(width: AppDimens.spaceS),
          Expanded(
            child: Text(
              '/ $total ${AppStrings.entriesSuffix}',
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          // Flexible : passe à la ligne si le texte est agrandi dans les réglages
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatCount(
                    remaining,
                    AppStrings.remainingOne,
                    AppStrings.remainingMany,
                  ),
                  style: AppTextStyles.bodyStrong.copyWith(
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: AppDimens.spaceXs),
                Text(
                  gate,
                  style: AppTextStyles.caption,
                  textAlign: TextAlign.end,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
