import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import '../formatters/senegal_phone_formatter.dart';

/// Champ numéro de téléphone avec l'indicatif du Sénégal devant.
class PhoneField extends StatelessWidget {
  const PhoneField({
    super.key,
    required this.onChanged,
    this.textInputAction = TextInputAction.next,
  });

  /// Reçoit les chiffres seuls, sans espaces.
  final ValueChanged<String> onChanged;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.phone,
      textInputAction: textInputAction,
      autofillHints: const [AutofillHints.telephoneNumberNational],
      inputFormatters: [SenegalPhoneFormatter()],
      style: AppTextStyles.input,
      onChanged: (text) => onChanged(text.replaceAll(' ', '')),
      decoration: InputDecoration(
        hintText: AppStrings.phoneHint,
        // shortcut: indicatif fixé au Sénégal, sans sélecteur de pays, à remplacer si d'autres pays arrivent
        prefixIcon: const Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimens.spaceM),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(AppStrings.senegalDialCode, style: AppTextStyles.input),
              SizedBox(width: AppDimens.spaceS),
              Text(AppStrings.senegalFlag, style: AppTextStyles.caption),
              SizedBox(width: AppDimens.spaceM),
              SizedBox(
                height: AppDimens.dividerHeight,
                child: VerticalDivider(width: AppDimens.borderWidth),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
