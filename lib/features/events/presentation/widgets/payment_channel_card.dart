import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/senegal_phone_formatter.dart';

/// Canal de paiement à cocher ; une fois activé, il demande son numéro de réception.
class PaymentChannelCard extends StatelessWidget {
  const PaymentChannelCard({
    super.key,
    required this.label,
    required this.enabled,
    required this.initialNumber,
    required this.onToggle,
    required this.onNumberChanged,
  });

  final String label;
  final bool enabled;

  /// Chiffres déjà saisis, pour retrouver le numéro en revenant sur l'étape.
  final String initialNumber;
  final VoidCallback onToggle;

  /// Reçoit les chiffres seuls, sans espaces.
  final ValueChanged<String> onNumberChanged;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppDurations.fast;

    return AnimatedContainer(
      duration: duration,
      decoration: BoxDecoration(
        color: enabled ? AppColors.selectedSurface : AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
        border: Border.all(
          color: enabled ? AppColors.primary : AppColors.surface,
          width: AppDimens.borderWidthFocused,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Toute la ligne du titre coche ou décoche le canal
          InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(AppDimens.radiusL),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimens.spaceM,
                AppDimens.spaceM,
                AppDimens.spaceS,
                AppDimens.spaceS,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(label, style: AppTextStyles.cardTitle),
                        if (!enabled) ...[
                          const SizedBox(height: AppDimens.spaceXs),
                          const Text(
                            AppStrings.enableToAddNumber,
                            style: AppTextStyles.caption,
                          ),
                        ],
                      ],
                    ),
                  ),
                  Checkbox(
                    value: enabled,
                    onChanged: (_) => onToggle(),
                    activeColor: AppColors.success,
                    side: const BorderSide(
                      color: AppColors.textMuted,
                      width: AppDimens.borderWidthFocused,
                    ),
                    semanticLabel: label,
                    // La ligne entière est déjà une zone tactile assez grande
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ],
              ),
            ),
          ),
          if (enabled)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimens.spaceM,
                0,
                AppDimens.spaceM,
                AppDimens.spaceM,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    AppStrings.receptionNumberLabel,
                    style: AppTextStyles.caption,
                  ),
                  const SizedBox(height: AppDimens.spaceS),
                  TextFormField(
                    initialValue: formatSenegalPhone(initialNumber),
                    keyboardType: TextInputType.phone,
                    inputFormatters: [SenegalPhoneFormatter()],
                    style: AppTextStyles.input,
                    onChanged: (text) =>
                        onNumberChanged(text.replaceAll(' ', '')),
                    decoration: InputDecoration(
                      hintText: AppStrings.phoneHint,
                      prefixText: '${AppStrings.senegalDialCode} ',
                      prefixStyle: AppTextStyles.input,
                      fillColor: AppColors.background,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
