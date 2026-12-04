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
  static const double logoHeightLarge = 40;
  static const double splashLogoHeight = 44;
  static const double dividerHeight = 24;

  /// Pastille d'icône dans un champ (cadenas, œil).
  static const double fieldIconBox = 24;
  static const double iconSize = 20;
  static const double iconSizeSmall = 16;
  static const double iconSizeXs = 14;

  /// Pastille d'icône en dégradé (bouton retour, flèche des boutons).
  static const double iconBadge = 36;
  static const double iconBadgeSmall = 24;

  /// Pastille d'icône d'un encart d'information.
  static const double noteIconBox = 28;

  /// Espace entre deux règles du mot de passe.
  static const double ruleSpacing = 10;

  /// Case d'un chiffre du code de vérification.
  static const double otpBoxHeight = 56;

  // Mes événements
  static const double eventThumb = 64;
  static const double segmentHeight = 36;
  static const double chipPaddingH = 10;
  static const double chipPaddingV = 4;
  static const double emptyIconBox = 72;
  static const double emptyIconSize = 32;
  static const double glowBlur = 24;
  static const double glowOffsetY = 8;

  // Scan
  static const double counterValue = 32;
  static const double scanCornerLength = 28;
  static const double scanCornerWidth = 3;
  static const double scanCornerInset = 44;
  static const double scanDot = 6;

  /// Grande pastille du résultat (entrée autorisée ou bloquée).
  static const double resultBadge = 72;
  static const double resultIcon = 36;

  /// Zone caméra un peu plus haute que large, comme sur la maquette.
  static const double scanAreaAspect = 0.95;

  // Nouvel événement
  static const double backButton = 32;
  static const double stepDot = 18;
  static const double stepHeight = 30;

  /// Photo de l'événement : un bandeau large.
  static const double eventPhotoAspect = 3.2;

  /// Épaisseur de la jauge des places attribuées.
  static const double progressHeight = 6;

  /// Fenêtre des conditions de création : arrondi et pastille du taux.
  static const double dialogRadius = 28;
  static const double rateBadge = 56;

  // Profil
  static const double accountAccentWidth = 28;
  static const double accountAccentHeight = 3;
  static const double chevronBadge = 20;

  /// Opacité des éléments inactifs (bouton d'un formulaire incomplet).
  static const double disabledOpacity = 0.4;

  /// Distance parcourue par les éléments qui apparaissent en glissant.
  static const double slideOffset = 16;
}
