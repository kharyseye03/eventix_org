import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../events/data/models/event.dart';

/// En-tête du contrôle : événement actif et bouton pour en changer.
class ActiveEventHeader extends StatelessWidget {
  const ActiveEventHeader({
    super.key,
    required this.event,
    required this.onChangeEvent,
  });

  final Event event;
  final VoidCallback onChangeEvent;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.activeEventOverline,
                style: AppTextStyles.overline.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppDimens.spaceS),
              Text(event.title, style: AppTextStyles.eventTitle),
              const SizedBox(height: AppDimens.spaceXs),
              Text(
                // Lieu ou ville vides (événement créé dans l'app) : pas de séparateur orphelin
                [
                  formatDayMonth(event.date),
                  [
                    event.venue,
                    event.city,
                  ].where((s) => s.isNotEmpty).join(', '),
                ].where((s) => s.isNotEmpty).join(AppStrings.dot),
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppDimens.spaceM),
        Padding(
          padding: const EdgeInsets.only(top: AppDimens.spaceL),
          child: TextButton(
            onPressed: onChangeEvent,
            style: TextButton.styleFrom(
              backgroundColor: AppColors.primarySurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimens.radiusS),
              ),
            ),
            child: const Text(AppStrings.changeEvent),
          ),
        ),
      ],
    );
  }
}
