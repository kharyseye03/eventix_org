import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';

/// Étapes de la création d'un événement ; l'étape en cours est surlignée en jaune.
class CreateEventSteps extends StatelessWidget {
  const CreateEventSteps({super.key, required this.currentIndex});

  final int currentIndex;

  static const List<String> _labels = [
    AppStrings.stepInfos,
    AppStrings.stepTickets,
    AppStrings.stepPayment,
    AppStrings.stepReview,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceXs),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
      ),
      child: Row(
        children: [
          for (var i = 0; i < _labels.length; i++)
            Expanded(
              child: Semantics(
                selected: i == currentIndex,
                child: Container(
                  height: AppDimens.stepHeight,
                  decoration: BoxDecoration(
                    color: i == currentIndex
                        ? AppColors.primarySurface
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppDimens.radiusPill),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: AppDimens.stepDot,
                        height: AppDimens.stepDot,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: i < currentIndex
                              ? AppColors.success
                              : i == currentIndex
                              ? AppColors.primary
                              : AppColors.border,
                          shape: BoxShape.circle,
                        ),
                        // Étape terminée : une coche à la place du numéro
                        child: i < currentIndex
                            ? const Icon(
                                Icons.check_rounded,
                                size: AppDimens.iconSizeXs,
                                color: AppColors.onDark,
                              )
                            : Text(
                                '${i + 1}',
                                style: AppTextStyles.captionStrong,
                              ),
                      ),
                      const SizedBox(width: AppDimens.spaceXs),
                      Flexible(
                        child: Text(
                          _labels[i],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: i == currentIndex
                              ? AppTextStyles.captionStrong
                              : AppTextStyles.caption.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
