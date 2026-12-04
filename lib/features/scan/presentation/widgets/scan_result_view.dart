import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/count_formatter.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/widgets/gradient_icon_badge.dart';
import '../../data/models/scan_result.dart';

/// Verdict d'un scan : entrée autorisée (vert) ou billet déjà scanné (rouge).
class ScanResultView extends StatelessWidget {
  const ScanResultView({
    super.key,
    required this.result,
    required this.entries,
    required this.total,
  });

  final ScanResult result;

  /// Entrées validées et billets payés de l'événement, après ce scan.
  final int entries;
  final int total;

  bool get _accepted => result.outcome == ScanOutcome.accepted;

  @override
  Widget build(BuildContext context) {
    final color = _accepted ? AppColors.success : AppColors.error;
    final validated = formatCount(
      entries,
      AppStrings.validatedEntryOne,
      AppStrings.validatedEntryMany,
    );
    final remaining = formatCount(
      (total - entries).clamp(0, total),
      AppStrings.remainingFemOne,
      AppStrings.remainingFemMany,
    );

    return Column(
      children: [
        // Semantics : le verdict est annoncé dès qu'il s'affiche
        Semantics(
          liveRegion: true,
          label: _accepted
              ? AppStrings.entryAllowed
              : AppStrings.alreadyScanned,
          child: GradientIconBadge(
            icon: _accepted ? Icons.check_rounded : Icons.gpp_bad_rounded,
            size: AppDimens.resultBadge,
            iconSize: AppDimens.resultIcon,
            radius: AppDimens.radiusL,
            glow: true,
            colors: _accepted
                ? AppColors.successGradient
                : AppColors.errorGradient,
            glowColor: _accepted ? AppColors.successGlow : AppColors.errorGlow,
          ),
        ),
        const SizedBox(height: AppDimens.spaceM),
        Text(
          _accepted ? AppStrings.ticketVerified : AppStrings.entryBlocked,
          style: AppTextStyles.overline.copyWith(color: color),
        ),
        const SizedBox(height: AppDimens.spaceXs),
        Text(
          _accepted ? AppStrings.entryAllowed : AppStrings.alreadyScanned,
          style: AppTextStyles.headline,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppDimens.spaceXs),
        Text(
          _accepted
              ? AppStrings.entryAllowedHint
              : AppStrings.alreadyScannedHint,
          style: AppTextStyles.body,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppDimens.spaceL),
        _TicketCard(result: result, accepted: _accepted),
        const SizedBox(height: AppDimens.spaceL),
        Text(
          _accepted
              ? '$validated${AppStrings.dot}$remaining'
              : '$validated${AppStrings.dot}${AppStrings.countUnchanged}',
          style: AppTextStyles.captionStrong.copyWith(
            color: _accepted ? AppColors.success : AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

/// Carte du billet scanné : numéro, type, prix et passage.
class _TicketCard extends StatelessWidget {
  const _TicketCard({required this.result, required this.accepted});

  final ScanResult result;
  final bool accepted;

  @override
  Widget build(BuildContext context) {
    final overline = AppTextStyles.overline.copyWith(
      color: AppColors.textSecondary,
    );
    final time = formatTime(result.firstScanAt);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: accepted ? AppColors.surface : AppColors.errorBackground,
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
        border: Border.all(
          color: accepted ? AppColors.border : AppColors.errorBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(result.ticketNumber, style: AppTextStyles.eventTitle),
          const SizedBox(height: AppDimens.spaceXs),
          Text(
            AppStrings.ticketNumber,
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Divider(
            height: AppDimens.spaceL,
            color: accepted ? AppColors.border : AppColors.errorBorder,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _Field(
                  label: AppStrings.ticketTypeOverline,
                  labelStyle: overline,
                  value: result.ticketType.name,
                ),
              ),
              const SizedBox(width: AppDimens.spaceM),
              Expanded(
                child: _Field(
                  label: AppStrings.paidVia,
                  labelStyle: overline.copyWith(
                    color: accepted ? AppColors.success : AppColors.primaryDark,
                  ),
                  value: formatPrice(result.ticketType.price),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimens.spaceM),
          Container(
            padding: const EdgeInsets.all(AppDimens.spaceS),
            decoration: BoxDecoration(
              color: accepted ? AppColors.successSoft : AppColors.errorSurface,
              borderRadius: BorderRadius.circular(AppDimens.radiusM),
            ),
            child: accepted
                ? Row(
                    children: [
                      const Icon(
                        Icons.check_box_rounded,
                        size: AppDimens.iconSize,
                        color: AppColors.success,
                      ),
                      const SizedBox(width: AppDimens.spaceS),
                      Expanded(
                        child: Text(
                          '${AppStrings.validatedAt}$time${AppStrings.dot}${result.gate}',
                          style: AppTextStyles.captionStrong,
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      const GradientIconBadge(
                        icon: Icons.watch_later_rounded,
                        colors: [AppColors.secure, AppColors.secure],
                      ),
                      const SizedBox(width: AppDimens.spaceS),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${AppStrings.firstPassage}$time',
                              style: AppTextStyles.captionStrong.copyWith(
                                color: AppColors.error,
                              ),
                            ),
                            Text(
                              result.gate,
                              style: AppTextStyles.caption.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const GradientIconBadge(
                        icon: Icons.priority_high_rounded,
                        size: AppDimens.fieldIconBox,
                        iconSize: AppDimens.iconSizeXs,
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.labelStyle,
    required this.value,
  });

  final String label;
  final TextStyle labelStyle;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: labelStyle),
        const SizedBox(height: AppDimens.spaceXs),
        Text(value, style: AppTextStyles.cardTitle),
      ],
    );
  }
}
