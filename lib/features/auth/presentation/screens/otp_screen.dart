import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/senegal_phone_formatter.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/page_header.dart';
import '../widgets/auth_layout.dart';
import '../widgets/otp_input.dart';

/// Création de compte, étape 2 : le code reçu par SMS.
class OtpScreen extends StatefulWidget {
  const OtpScreen({
    super.key,
    required this.phone,
    required this.onVerified,
    required this.onEditPhone,
  });

  /// Numéro saisi à l'étape précédente (9 chiffres, sans espaces).
  final String phone;
  final VoidCallback onVerified;
  final VoidCallback onEditPhone;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const int _codeLength = 6;

  String _code = '';

  bool get _canSubmit => _code.length == _codeLength;

  void _submit() {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    // shortcut: tout code à 6 chiffres est accepté, à vérifier via l'API quand elle sera prête
    widget.onVerified();
  }

  void _resend() {
    // shortcut: aucun SMS n'est renvoyé, à brancher sur l'API d'envoi du code
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(AppStrings.codeResent)));
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      content: [
        const PageHeader(
          title: AppStrings.otpTitle,
          subtitle: AppStrings.otpSubtitle,
        ),
        const SizedBox(height: AppDimens.spaceS),
        Text(
          '${AppStrings.senegalDialCode} ${maskSenegalPhone(widget.phone)}',
          style: AppTextStyles.bodyStrong,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: widget.onEditPhone,
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            child: const Text(AppStrings.editPhone),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        OtpInput(
          length: _codeLength,
          onChanged: (value) => setState(() => _code = value),
        ),
        const SizedBox(height: AppDimens.spaceL),
        const Text(
          AppStrings.codeNotReceived,
          style: AppTextStyles.caption,
          textAlign: TextAlign.center,
        ),
        Center(
          child: TextButton(
            onPressed: _resend,
            child: const Text(AppStrings.resendCode),
          ),
        ),
      ],
      // Le bouton descend en bas de l'écran, au-dessus de la mention
      footer: [
        PrimaryButton(
          label: AppStrings.verifyCode,
          onPressed: _canSubmit ? _submit : null,
        ),
        const SizedBox(height: AppDimens.spaceM),
        const Text(
          AppStrings.otpFooter,
          style: AppTextStyles.caption,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
