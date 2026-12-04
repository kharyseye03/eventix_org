import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Champ mot de passe : cadenas devant, bouton afficher / masquer derrière.
class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.onChanged,
    this.textInputAction = TextInputAction.done,
    this.onSubmitted,
    this.autofillHints = const [AutofillHints.password],
  });

  final ValueChanged<String> onChanged;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onSubmitted;

  /// AutofillHints.newPassword à la création du compte.
  final List<String> autofillHints;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: _obscured,
      textInputAction: widget.textInputAction,
      autofillHints: widget.autofillHints,
      style: AppTextStyles.input,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      decoration: InputDecoration(
        hintText: AppStrings.passwordHint,
        prefixIcon: const _FieldIconBox(icon: Icons.lock_rounded),
        suffixIcon: IconButton(
          tooltip: _obscured
              ? AppStrings.showPassword
              : AppStrings.hidePassword,
          onPressed: () => setState(() => _obscured = !_obscured),
          icon: _FieldIconBox(
            icon: _obscured
                ? Icons.visibility_off_rounded
                : Icons.visibility_rounded,
          ),
        ),
      ),
    );
  }
}

/// Petite pastille grise qui porte une icône de champ.
class _FieldIconBox extends StatelessWidget {
  const _FieldIconBox({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      widthFactor: 1,
      child: Container(
        width: AppDimens.fieldIconBox,
        height: AppDimens.fieldIconBox,
        margin: const EdgeInsets.symmetric(horizontal: AppDimens.spaceM),
        decoration: BoxDecoration(
          color: AppColors.textSecondary,
          borderRadius: BorderRadius.circular(AppDimens.radiusS),
        ),
        child: Icon(icon, size: AppDimens.iconSizeXs, color: AppColors.onDark),
      ),
    );
  }
}
