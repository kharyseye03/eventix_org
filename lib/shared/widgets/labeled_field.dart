import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Libellé posé au-dessus d'un champ de saisie.
class LabeledField extends StatelessWidget {
  const LabeledField({super.key, required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.label),
        const SizedBox(height: AppDimens.spaceS),
        child,
      ],
    );
  }
}
