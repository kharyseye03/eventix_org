import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';

/// Ligne centrée « question + lien » (« Déjà un compte ? Se connecter »).
class InlineLink extends StatelessWidget {
  const InlineLink({
    super.key,
    required this.question,
    required this.link,
    required this.onTap,
  });

  final String question;
  final String link;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Wrap : passe à la ligne si le texte est agrandi dans les réglages du téléphone
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(question, style: AppTextStyles.body),
        TextButton(onPressed: onTap, child: Text(link)),
      ],
    );
  }
}
