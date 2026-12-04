import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Logo Eventix (ticket étoilé, « Event » en noir et « ix » doré).
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.height = AppDimens.logoHeight});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.logo,
      height: height,
      semanticLabel: AppStrings.appName,
      // Lissage soigné : l'image source est réduite à l'affichage
      filterQuality: FilterQuality.medium,
    );
  }
}
