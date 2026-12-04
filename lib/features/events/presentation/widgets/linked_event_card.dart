import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/count_formatter.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../data/models/event.dart';
import 'event_status_chip.dart';

/// Carte d'un événement lié, sélectionnable pour le contrôle.
class LinkedEventCard extends StatelessWidget {
  const LinkedEventCard({
    super.key,
    required this.event,
    required this.selected,
    required this.onTap,
  });

  final Event event;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppDurations.fast;
    final date = event.hasTime
        ? '${formatDayMonth(event.date)}${AppStrings.dot}${formatTime(event.date)}'
        : formatDayMonth(event.date);
    final stats =
        '${formatCount(event.paidCount, AppStrings.paidOne, AppStrings.paidMany)}'
        '${AppStrings.dot}'
        '${formatCount(event.entryCount, AppStrings.entryOne, AppStrings.entryMany)}';

    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: duration,
          padding: const EdgeInsets.all(AppDimens.spaceM),
          decoration: BoxDecoration(
            color: selected ? AppColors.selectedSurface : AppColors.background,
            borderRadius: BorderRadius.circular(AppDimens.radiusL),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected
                  ? AppDimens.borderWidthFocused
                  : AppDimens.borderWidth,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  EventStatusChip(status: event.status),
                  const Spacer(),
                  if (selected) ...[
                    const Icon(
                      Icons.check_circle_rounded,
                      size: AppDimens.iconSizeSmall,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: AppDimens.spaceXs),
                    const Text(
                      AppStrings.selected,
                      style: AppTextStyles.captionStrong,
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppDimens.spaceM),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppDimens.radiusS),
                    child: Image.asset(
                      event.image,
                      width: AppDimens.eventThumb,
                      height: AppDimens.eventThumb,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: AppDimens.spaceM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(event.title, style: AppTextStyles.cardTitle),
                        const SizedBox(height: AppDimens.spaceXs),
                        Text(
                          date,
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: AppDimens.spaceXs),
                        Text(
                          [
                            event.venue,
                            event.city,
                          ].where((s) => s.isNotEmpty).join(AppStrings.dot),
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.spaceM),
              Text(
                stats,
                style: AppTextStyles.captionStrong.copyWith(
                  color: selected
                      ? AppColors.primaryDark
                      : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
