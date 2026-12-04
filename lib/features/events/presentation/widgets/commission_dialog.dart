import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../data/commission.dart';

/// Affiche les conditions de création (commission) ; true si l'organisateur accepte.
/// [examplePrice] : prix d'un ticket pour l'exemple, null pour masquer l'exemple.
Future<bool> showCommissionDialog(
  BuildContext context, {
  required int? examplePrice,
}) async {
  final accepted = await showDialog<bool>(
    context: context,
    builder: (context) => CommissionDialog(examplePrice: examplePrice),
  );
  return accepted ?? false;
}

class CommissionDialog extends StatelessWidget {
  const CommissionDialog({super.key, required this.examplePrice});

  final int? examplePrice;

  @override
  Widget build(BuildContext context) {
    const rate = '$commissionPercent${AppStrings.percent}';
    final body = AppTextStyles.body.copyWith(color: AppColors.textPrimary);

    return Dialog(
      backgroundColor: AppColors.background,
      surfaceTintColor: AppColors.background,
      insetPadding: const EdgeInsets.all(AppDimens.spaceM),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.dialogRadius),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.spaceL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: AppDimens.rateBadge,
                  height: AppDimens.rateBadge,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primarySurface,
                    borderRadius: BorderRadius.circular(AppDimens.radiusM),
                  ),
                  child: Text(
                    rate,
                    style: AppTextStyles.title.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: AppStrings.close,
                  onPressed: () => Navigator.of(context).pop(false),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.errorSurface,
                    foregroundColor: AppColors.error,
                  ),
                  icon: const Icon(
                    Icons.close_rounded,
                    size: AppDimens.iconSizeSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.spaceL),
            const Text(
              AppStrings.commissionTitle,
              style: AppTextStyles.eventTitle,
            ),
            const SizedBox(height: AppDimens.spaceM),
            Text.rich(
              TextSpan(
                style: body,
                children: [
                  const TextSpan(text: AppStrings.commissionIntro),
                  TextSpan(
                    text: rate,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const TextSpan(text: AppStrings.commissionOutro),
                ],
              ),
            ),
            if (examplePrice != null) ...[
              const SizedBox(height: AppDimens.spaceM),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppDimens.spaceM),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppDimens.radiusL),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.example,
                      style: AppTextStyles.captionStrong.copyWith(
                        color: AppColors.primaryDark,
                      ),
                    ),
                    const SizedBox(height: AppDimens.spaceXs),
                    Text(
                      '${AppStrings.forATicketAt}${formatPrice(examplePrice!)}',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      '${AppStrings.commissionLabel}'
                      '${formatPrice(commissionFor(examplePrice!))}',
                      style: AppTextStyles.title.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: AppDimens.spaceM),
            Text(
              AppStrings.commissionNote,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppDimens.spaceL),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text(
                  AppStrings.acceptAndCreate,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: AppDimens.spaceS),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.textSecondary,
                ),
                child: const Text(AppStrings.cancel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
