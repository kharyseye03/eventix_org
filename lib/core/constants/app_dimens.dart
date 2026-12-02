/// Espacements, arrondis et tailles communs.
abstract final class AppDimens {
  // Espacements
  static const double spaceXs = 4;
  static const double spaceS = 8;
  static const double spaceM = 16;
  static const double spaceL = 24;
  static const double spaceXl = 32;

  /// Marge horizontale des écrans.
  static const double screenPadding = 24;

  // Arrondis
  static const double radiusS = 8;
  static const double radiusM = 14;
  static const double radiusL = 20;
  static const double radiusPill = 100;

  // Tailles
  static const double buttonHeight = 56;
  static const double fieldHeight = 56;
  static const double borderWidth = 1;
  static const double borderWidthFocused = 1.5;
  static const double logoHeight = 32;
  static const double iconSize = 20;
  static const double iconSizeSmall = 16;

  /// Pastille d'icône en dégradé (bouton retour, flèche des boutons).
  static const double iconBadge = 36;
  static const double iconBadgeSmall = 24;

  /// Opacité des éléments inactifs (bouton d'un formulaire incomplet).
  static const double disabledOpacity = 0.4;

  /// Distance parcourue par les éléments qui apparaissent en glissant.
  static const double slideOffset = 16;
}
