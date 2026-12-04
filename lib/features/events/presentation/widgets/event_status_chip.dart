import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../data/models/event.dart';

/// Pastille de statut : verte pour un événement en cours, grise sinon.
class EventStatusChip extends StatelessWidget {
  const EventStatusChip({super.key, required this.status});

  final EventStatus status;

  @override
  Widget build(BuildContext context) {
    final ongoing = status == EventStatus.ongoing;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.chipPaddingH,
        vertical: AppDimens.chipPaddingV,
      ),
      decoration: BoxDecoration(
        color: ongoing ? AppColors.successSurface : AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusS),
      ),
      child: Text(
        status.label,
        style: AppTextStyles.captionStrong.copyWith(
          color: ongoing ? AppColors.success : AppColors.textSecondary,
        ),
      ),
    );
  }
}
