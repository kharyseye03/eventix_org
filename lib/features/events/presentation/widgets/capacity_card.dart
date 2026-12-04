import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/count_formatter.dart';

/// Capacité totale de l'événement et places déjà réparties entre les types de tickets.
class CapacityCard extends StatelessWidget {
  const CapacityCard({
    super.key,
    required this.capacity,
    required this.assigned,
  });

  final int capacity;
  final int assigned;

  @override
  Widget build(BuildContext context) {
    final remaining = (capacity - assigned).clamp(0, capacity);
    final progress = capacity == 0
        ? 0.0
        : (assigned / capacity).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.primarySurface,
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            AppStrings.totalCapacityOverline,
            style: AppTextStyles.overline,
          ),
          const SizedBox(height: AppDimens.spaceS),
          Row(
            children: [
              Expanded(
                child: Text(
                  '$capacity ${AppStrings.placesSuffix}',
                  style: AppTextStyles.eventTitle,
                ),
              ),
              Text(
                formatCount(
                  remaining,
                  AppStrings.remainingPlaceOne,
                  AppStrings.remainingPlaceMany,
                ),
                style: AppTextStyles.captionStrong.copyWith(
                  color: AppColors.primaryDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimens.spaceXs),
          Text(
            '$assigned / $capacity ${AppStrings.placesAssigned}',
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppDimens.spaceS),
          LinearProgressIndicator(
            value: progress,
            minHeight: AppDimens.progressHeight,
            color: AppColors.primary,
            backgroundColor: AppColors.background,
            borderRadius: BorderRadius.circular(AppDimens.radiusPill),
          ),
        ],
      ),
    );
  }
}
