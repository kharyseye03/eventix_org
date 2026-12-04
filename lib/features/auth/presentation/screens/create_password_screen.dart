import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/labeled_field.dart';
import '../../../../shared/widgets/password_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../data/password_policy.dart';
import '../../../../shared/widgets/page_header.dart';
import '../widgets/auth_layout.dart';
import '../widgets/password_rules.dart';

/// Création de compte, étape 3 : le mot de passe des prochaines connexions.
class CreatePasswordScreen extends StatefulWidget {
  const CreatePasswordScreen({
    super.key,
    required this.phone,
    required this.onAccountCreated,
  });

  /// Numéro vérifié à l'étape précédente (9 chiffres, sans espaces).
  final String phone;
  final VoidCallback onAccountCreated;

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  String _password = '';
  String _confirmation = '';

  // shortcut: règles du mot de passe non bloquantes pendant la phase maquette (pour tester vite),
  // à remettre avant le build de l'APK : remplacer par PasswordPolicy.isValid(_password, _confirmation)
  bool get _canSubmit => true;

  void _submit() {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    // shortcut: le compte n'est créé nulle part, à envoyer à l'API (numéro + mot de passe)
    // quand elle sera prête
    widget.onAccountCreated();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      content: [
        const PageHeader(
          overline: AppStrings.passwordOverline,
          title: AppStrings.passwordTitle,
          subtitle: AppStrings.passwordSubtitle,
        ),
        const SizedBox(height: AppDimens.spaceXl),
        LabeledField(
          label: AppStrings.newPasswordLabel,
          child: PasswordField(
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
            onChanged: (value) => setState(() => _password = value),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        LabeledField(
          label: AppStrings.confirmPasswordLabel,
          child: PasswordField(
            autofillHints: const [AutofillHints.newPassword],
            onChanged: (value) => setState(() => _confirmation = value),
            onSubmitted: (_) => _submit(),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        PasswordRules(
          rules: [
            (
              label: AppStrings.ruleMinLength,
              met: PasswordPolicy.hasMinLength(_password),
            ),
            (
              label: AppStrings.ruleLetterAndDigit,
              met: PasswordPolicy.hasLetterAndDigit(_password),
            ),
            (
              label: AppStrings.ruleMatch,
              met: PasswordPolicy.matches(_password, _confirmation),
            ),
          ],
        ),
      ],
      // Le bouton est en bas de l'écran sur la maquette
      footer: [
        PrimaryButton(
          label: AppStrings.createMyAccount,
          onPressed: _canSubmit ? _submit : null,
        ),
      ],
    );
  }
}
