import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/senegal_phone_formatter.dart';
import '../../../../shared/widgets/info_note.dart';
import '../../../../shared/widgets/labeled_field.dart';
import '../../../../shared/widgets/phone_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/page_header.dart';
import '../widgets/auth_layout.dart';
import '../widgets/inline_link.dart';

/// Création de compte, étape 1 : le numéro qui recevra le code SMS.
class SignupScreen extends StatefulWidget {
  const SignupScreen({
    super.key,
    required this.onCodeRequested,
    required this.onGoToLogin,
  });

  /// Reçoit le numéro (9 chiffres, sans espaces).
  final ValueChanged<String> onCodeRequested;
  final VoidCallback onGoToLogin;

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  String _phone = '';

  bool get _canSubmit => isValidSenegalMobile(_phone);

  void _submit() {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    // shortcut: aucun SMS n'est envoyé, à brancher sur l'API d'envoi du code
    widget.onCodeRequested(_phone);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      content: [
        const PageHeader(
          title: AppStrings.signupTitle,
          subtitle: AppStrings.signupSubtitle,
        ),
        const SizedBox(height: AppDimens.spaceXl),
        LabeledField(
          label: AppStrings.phoneLabel,
          child: PhoneField(
            textInputAction: TextInputAction.done,
            onChanged: (value) => setState(() => _phone = value),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        const InfoNote(
          icon: Icons.verified_user_rounded,
          title: AppStrings.smsCheckTitle,
          message: AppStrings.smsCheckMessage,
        ),
      ],
      // Le bouton descend avec le lien : pas de grand vide entre les deux
      footer: [
        PrimaryButton(
          label: AppStrings.receiveCode,
          onPressed: _canSubmit ? _submit : null,
        ),
        const SizedBox(height: AppDimens.spaceM),
        InlineLink(
          question: AppStrings.alreadyAccount,
          link: AppStrings.goToLogin,
          onTap: widget.onGoToLogin,
        ),
      ],
    );
  }
}
