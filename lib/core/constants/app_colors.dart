import 'package:flutter/material.dart';

/// Toutes les couleurs de l'app.
abstract final class AppColors {
  // Couleurs de marque, partagées avec l'app client
  static const Color primary = Color(0xFFF5C431);
  static const Color accent = Color(0xFFF39A1E);

  // shortcut: valeurs relevées à l'œil sur les maquettes, à remplacer par les valeurs exactes du Figma
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF4F5F4);
  static const Color border = Color(0xFFE4E5E4);
  static const Color textPrimary = Color(0xFF0B0D0C);
  static const Color textSecondary = Color(0xFF6B6E6C);
  static const Color textMuted = Color(0xFF9A9C9B);

  /// Surtitres (« CONNEXION ») et liens : un jaune foncé lisible sur fond blanc.
  static const Color primaryDark = Color(0xFF8A6A00);

  /// Fond des encarts d'information (vérification SMS, capacité totale).
  static const Color primarySurface = Color(0xFFFFF6D9);

  static const Color success = Color(0xFF2FB774);
  static const Color successSurface = Color(0xFFDDF3E6);
  static const Color secure = Color(0xFF7B5CF0);
  static const Color error = Color(0xFFE5484D);

  /// Bouton secondaire plein (« Ajouter un événement »).
  static const Color dark = textPrimary;

  // Texte posé sur le jaune : le noir garde le contraste
  static const Color onPrimary = textPrimary;
  static const Color onDark = background;

  /// Dégradé des pastilles d'icônes (bouton retour, flèches des boutons).
  static const List<Color> iconGradient = [primary, accent];
}
