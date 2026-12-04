import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';

/// Une règle du mot de passe et son état.
typedef PasswordRule = ({String label, bool met});

/// Liste des règles du mot de passe, cochées au fur et à mesure de la saisie.
/// L'encart passe au vert quand toutes sont respectées.
class PasswordRules extends StatelessWidget {
  const PasswordRules({super.key, required this.rules});

  final List<PasswordRule> rules;

  @override
  Widget build(BuildContext context) {
    final allMet = rules.every((rule) => rule.met);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppDurations.normal;

    return AnimatedContainer(
      duration: duration,
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: allMet ? AppColors.successSurface : AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < rules.length; i++) ...[
            if (i > 0) const SizedBox(height: AppDimens.ruleSpacing),
            _RuleRow(rule: rules[i]),
          ],
        ],
      ),
    );
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({required this.rule});

  final PasswordRule rule;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label:
          '${rule.label}, ${rule.met ? AppStrings.ruleMet : AppStrings.ruleNotMet}',
      excludeSemantics: true,
      child: Row(
        children: [
          Icon(
            rule.met
                ? Icons.check_box_rounded
                : Icons.check_box_outline_blank_rounded,
            size: AppDimens.iconSize,
            color: rule.met ? AppColors.success : AppColors.textMuted,
          ),
          const SizedBox(width: AppDimens.spaceS),
          Expanded(
            child: Text(
              rule.label,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
