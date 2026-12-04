import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Affiche un court message en bas de l'écran, en remplaçant le précédent.
void showAppMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Prévient que l'action touchée n'est pas encore disponible.
void showComingSoon(BuildContext context) =>
    showAppMessage(context, AppStrings.comingSoon);
