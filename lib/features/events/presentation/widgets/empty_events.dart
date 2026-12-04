import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../../shared/widgets/gradient_icon_badge.dart';
import '../../../../shared/widgets/primary_button.dart';

/// État vide : aucune équipe n'a encore d'événement à contrôler.
class EmptyEvents extends StatelessWidget {
  const EmptyEvents({super.key, required this.onAddEvent});

  final VoidCallback onAddEvent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const FadeSlideIn(
          child: Center(
            child: GradientIconBadge(
              icon: Icons.calendar_month_rounded,
              size: AppDimens.emptyIconBox,
              iconSize: AppDimens.emptyIconSize,
              radius: AppDimens.radiusL,
              glow: true,
            ),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        const FadeSlideIn(
          order: 1,
          child: Text(
            AppStrings.emptyEventsHeading,
            style: AppTextStyles.title,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: AppDimens.spaceM),
        const FadeSlideIn(
          order: 2,
          child: Text(
            AppStrings.emptyEventsMessage,
            style: AppTextStyles.body,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        PrimaryButton(
          label: AppStrings.addEvent,
          icon: Icons.add_rounded,
          iconFirst: true,
          onPressed: onAddEvent,
        ),
        const SizedBox(height: AppDimens.spaceM),
        const Text(
          AppStrings.emptyEventsFooter,
          style: AppTextStyles.caption,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
