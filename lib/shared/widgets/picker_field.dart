import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Champ qui ouvre un sélecteur (date, heure…) au lieu du clavier.
/// Il a l'apparence d'un champ de saisie, grâce au thème des champs.
class PickerField extends StatelessWidget {
  const PickerField({
    super.key,
    required this.value,
    required this.hint,
    required this.leading,
    required this.onTap,
  });

  /// Valeur affichée ; null : on montre [hint].
  final String? value;
  final String hint;
  final Widget leading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
        child: InputDecorator(
          isEmpty: value == null,
          decoration: InputDecoration(
            hintText: hint,
            // Marge réduite après la pastille : les champs étroits (heure) gardent leur place
            prefixIcon: Padding(
              padding: const EdgeInsets.only(
                left: AppDimens.spaceM,
                right: AppDimens.spaceS,
              ),
              child: leading,
            ),
            prefixIconConstraints: const BoxConstraints(),
          ),
          // Une seule ligne : la valeur ne passe jamais à la ligne
          child: Text(
            value ?? '',
            style: AppTextStyles.input,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
