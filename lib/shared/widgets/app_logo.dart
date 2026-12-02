import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Logo Eventix : un ticket suivi de « Event » en noir et « ix » en jaune.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.height = AppDimens.logoHeight});

  final double height;

  @override
  Widget build(BuildContext context) {
    // shortcut: logo dessiné avec une icône et du texte, faute de fichier lisible sur fond blanc,
    // à remplacer par Image.asset dès qu'un PNG transparent foncé est fourni
    final textStyle = AppTextStyles.headline.copyWith(fontSize: height);

    return Semantics(
      label: AppStrings.appName,
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.confirmation_number_outlined,
              size: height,
              color: AppColors.textPrimary,
            ),
            const SizedBox(width: AppDimens.spaceXs),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: AppStrings.logoStart, style: textStyle),
                  TextSpan(
                    text: AppStrings.logoEnd,
                    style: textStyle.copyWith(color: AppColors.primary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
