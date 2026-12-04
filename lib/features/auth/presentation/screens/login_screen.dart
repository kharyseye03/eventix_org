import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/senegal_phone_formatter.dart';
import '../../../../shared/widgets/labeled_field.dart';
import '../../../../shared/widgets/password_field.dart';
import '../../../../shared/widgets/phone_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/page_header.dart';
import '../widgets/auth_layout.dart';

/// Connexion de l'organisateur : numéro de téléphone et mot de passe.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.onLoggedIn,
    required this.onCreateAccount,
  });

  final VoidCallback onLoggedIn;
  final VoidCallback onCreateAccount;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _phone = '';
  String _password = '';

  bool get _canSubmit => isValidSenegalMobile(_phone) && _password.isNotEmpty;

  void _submit() {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    // shortcut: aucun appel API, tout formulaire complet est accepté,
    // à remplacer par la vraie connexion quand l'API sera prête
    widget.onLoggedIn();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      content: [
        const PageHeader(
          overline: AppStrings.loginOverline,
          title: AppStrings.loginTitle,
          subtitle: AppStrings.loginSubtitle,
        ),
        const SizedBox(height: AppDimens.spaceXl),
        LabeledField(
          label: AppStrings.phoneLabel,
          child: PhoneField(
            onChanged: (value) => setState(() => _phone = value),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        LabeledField(
          label: AppStrings.passwordLabel,
          child: PasswordField(
            onChanged: (value) => setState(() => _password = value),
            onSubmitted: (_) => _submit(),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        PrimaryButton(
          label: AppStrings.loginButton,
          onPressed: _canSubmit ? _submit : null,
        ),
      ],
      footer: [
        const Text(
          AppStrings.noAccountYet,
          style: AppTextStyles.body,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppDimens.spaceS),
        OutlinedButton(
          onPressed: widget.onCreateAccount,
          child: const Text(AppStrings.createAccount),
        ),
        const SizedBox(height: AppDimens.spaceM),
        const Text(
          AppStrings.loginFooter,
          style: AppTextStyles.caption,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
