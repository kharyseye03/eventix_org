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
  static const Color successSurface = Color(0xFFC6EAD9);
  static const Color secure = Color(0xFF7B5CF0);

  /// Pastille de la recherche.
  static const Color info = Color(0xFF3B82F6);

  // Pastilles des entrées du profil
  static const List<Color> infoGradient = [Color(0xFF6AA8FF), info];
  static const List<Color> secureGradient = [Color(0xFFA08AF7), secure];
  static const Color error = Color(0xFFE5484D);

  /// Fond rouge pâle du bouton de fermeture d'une fenêtre.
  static const Color errorSurface = Color(0xFFFDE8E8);

  // Résultat du scan : vert si l'entrée est autorisée, rouge si elle est bloquée
  static const List<Color> successGradient = [Color(0xFF4FD08F), success];
  static const List<Color> errorGradient = [Color(0xFFF58A6E), error];
  static const Color successGlow = Color(0x402FB774);
  static const Color errorGlow = Color(0x40E5484D);
  static const Color successSoft = Color(0xFFE3F5EB);
  static const Color errorBackground = Color(0xFFFFF4F1);
  static const Color errorBorder = Color(0xFFF6CFC7);

  /// Fond de la carte de l'événement sélectionné.
  static const Color selectedSurface = Color(0xFFFFFBEE);

  /// Ombre lumineuse sous la grande pastille de l'état vide.
  static const Color glow = Color(0x40F39A1E);

  /// Fond de la zone caméra avant que l'image n'arrive.
  static const Color cameraBackground = Color(0xFF1C1E1D);

  /// Pastille posée sur l'image de la caméra.
  static const Color cameraChip = Color(0xB30B0D0C);

  /// Bouton secondaire plein (« Ajouter un événement »).
  static const Color dark = textPrimary;

  // Texte posé sur le jaune : le noir garde le contraste
  static const Color onPrimary = textPrimary;
  static const Color onDark = background;

  /// Dégradé des pastilles d'icônes (bouton retour, flèches des boutons).
  static const List<Color> iconGradient = [primary, accent];
}
