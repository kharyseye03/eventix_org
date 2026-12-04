/// Tous les textes de l'app.
abstract final class AppStrings {
  static const String appName = 'Eventix Org';

  // Champs communs
  static const String phoneLabel = 'Numéro de téléphone';
  static const String phoneHint = '77 000 00 00';
  static const String senegalFlag = '🇸🇳';
  static const String senegalDialCode = '+221';
  static const String passwordLabel = 'Mot de passe';
  static const String passwordHint = '••••••••••••';
  static const String showPassword = 'Afficher le mot de passe';
  static const String hidePassword = 'Masquer le mot de passe';

  // Connexion
  static const String loginOverline = 'CONNEXION';
  static const String loginTitle = 'Content de vous\nretrouver.';
  static const String loginSubtitle =
      'Saisissez votre numéro de téléphone\net votre mot de passe.';
  static const String loginButton = 'Se connecter';
  static const String noAccountYet = 'Pas encore de compte ?';
  static const String createAccount = 'Créer un compte';
  static const String loginFooter =
      'Utilisez le même numéro à chaque connexion.';

  // Inscription
  static const String signupTitle = 'Créons votre\ncompte.';
  static const String signupSubtitle =
      'Saisissez votre numéro pour recevoir\nun code de vérification par SMS.';
  static const String smsCheckTitle = 'Vérification par SMS';
  static const String smsCheckMessage =
      'Le code permet de confirmer que\nce numéro vous appartient.';
  static const String receiveCode = 'Recevoir le code';
  static const String alreadyAccount = 'Déjà un compte ?';
  static const String goToLogin = 'Se connecter';

  // Vérification du code
  static const String otpTitle = 'Vérifiez votre\nnuméro.';
  static const String otpSubtitle = 'Saisissez le code à 6 chiffres envoyé au';
  static const String editPhone = 'Modifier le numéro';
  static const String otpFieldLabel = 'Code de vérification à 6 chiffres';
  static const String codeNotReceived = 'Code non reçu ?';
  static const String resendCode = 'Renvoyer le code';
  static const String codeResent = 'Un nouveau code vous a été envoyé.';
  static const String verifyCode = 'Vérifier le code';
  static const String otpFooter = 'Ne partagez jamais ce code avec quelqu\'un.';

  // Création du mot de passe
  static const String passwordOverline = 'CRÉATION DU COMPTE';
  static const String passwordTitle = 'Créez votre\nmot de passe.';
  static const String passwordSubtitle =
      'Votre numéro est vérifié. Choisissez un mot\nde passe pour vos prochaines connexions.';
  static const String newPasswordLabel = 'Créer un mot de passe';
  static const String confirmPasswordLabel = 'Confirmer le mot de passe';
  static const String ruleMinLength = '12 caractères minimum';
  static const String ruleLetterAndDigit = 'Une lettre et un chiffre minimum';
  static const String ruleMatch = 'Les deux saisies correspondent';
  static const String ruleMet = 'Respecté';
  static const String ruleNotMet = 'Pas encore respecté';
  static const String createMyAccount = 'Créer mon compte';

  // Mes événements
  static const String eventsTitle = 'Quel événement\ncontrôlez-vous ?';
  static const String eventsSubtitle =
      'Choisissez l\'événement lié à votre équipe.\nLe contrôle reste limité à cette sélection.';
  static const String linkedEventsOverline = 'ÉVÉNEMENTS LIÉS';
  static const String linkedEventsTitle = 'Événements liés';
  static const String eventOne = 'événement';
  static const String eventMany = 'événements';
  static const String filterAll = 'Tous';
  static const String filterUpcoming = 'À venir';
  static const String filterOngoing = 'En cours';
  static const String filterPast = 'Passés';
  static const String statusUpcoming = 'À venir';
  static const String statusOngoing = 'En cours';
  static const String statusPast = 'Passé';
  static const String selected = 'Sélectionné';
  static const String paidOne = 'payé';
  static const String paidMany = 'payés';
  static const String entryOne = 'entrée';
  static const String entryMany = 'entrées';
  static const String noEventInFilter = 'Aucun événement dans cette catégorie.';
  static const String openScan = 'Ouvrir le scan';
  static const String addEvent = 'Ajouter un événement';
  static const String comingSoon = 'Bientôt disponible.';

  // Mes événements : état vide
  static const String emptyEventsTitle = 'Vos événements';
  static const String emptyEventsSubtitle =
      'Retrouvez ici les événements de votre équipe.\nAjoutez-en un pour commencer le contrôle.';
  static const String emptyEventsHeading = 'Aucun événement\npour le moment';
  static const String emptyEventsMessage =
      'Votre liste est encore vide.\nAjoutez un événement pour commencer.';
  static const String emptyEventsFooter =
      'Les événements ajoutés apparaîtront ici.';

  // Onglets
  static const String tabScan = 'Scan';
  static const String tabPaidTickets = 'Billets payés';
  static const String tabScanned = 'Déjà scannés';
  static const String tabProfile = 'Profil';
  static const String comingSoonTitle = 'Bientôt disponible';

  // Scan
  static const String activeEventOverline = 'ÉVÉNEMENT ACTIF';
  static const String changeEvent = 'Changer';
  static const String entriesSuffix = 'entrées';
  static const String remainingOne = 'restant';
  static const String remainingMany = 'restants';
  static const String mainGate = 'Entrée principale';
  static const String autoScan = 'SCAN AUTOMATIQUE';
  static const String scanInstruction = 'Placez le QR dans le cadre';
  static const String scanHint = 'Le contrôle se lance automatiquement.';
  // Résultat du scan
  static const String ticketVerified = 'BILLET VÉRIFIÉ';
  static const String entryAllowed = 'Entrée autorisée';
  static const String entryAllowedHint =
      'Paiement confirmé · Première utilisation';
  static const String entryBlocked = 'ENTRÉE BLOQUÉE';
  static const String alreadyScanned = 'Billet déjà scanné';
  static const String alreadyScannedHint =
      'Ne pas autoriser une nouvelle entrée.';
  static const String ticketNumber = 'Numéro du ticket';
  static const String ticketTypeOverline = 'TYPE DE BILLET';
  static const String paidVia = 'PAYÉ VIA EVENTIX';
  static const String validatedAt = 'Validé à ';
  static const String firstPassage = 'Premier passage : ';
  static const String validatedEntryOne = 'entrée validée';
  static const String validatedEntryMany = 'entrées validées';
  static const String remainingFemOne = 'restante';
  static const String remainingFemMany = 'restantes';
  static const String countUnchanged = 'Comptage inchangé';
  static const String scanNext = 'Scanner le suivant';
  static const String resumeScan = 'Reprendre le scan';
  // Listes de billets (onglets Billets payés et Déjà scannés)
  static const String paidTicketsSubtitle = 'Paiements confirmés via Eventix';
  static const String sold = 'Vendu';
  static const String alreadyScannedStat = 'Déjà scannés';
  static const String toScan = 'À scanner';
  static const String scanned = 'Scannés';
  static const String scannedAt = 'Scanné · ';
  static const String ticketSearchHint = 'Nom ou référence du billet';
  static const String all = 'Tous';
  static const String ticketsShownOne = 'billet affiché sur ';
  static const String ticketsShownMany = 'billets affichés sur ';
  static const String upToDate = 'À jour · ';
  static const String unknownHolder = 'Titulaire inconnu';
  static const String noTicketFound = 'Aucun billet ne correspond.';
  static const String scannedSubtitle = 'Uniquement les entrées autorisées';
  static const String entryOneSuffix = 'entrée';
  static const String duplicatesExcluded = 'Doublons exclus du comptage';
  // Profil
  static const String profileTitle = 'Mon profil';
  static const String profileSubtitle =
      'Gérez votre compte et vos préférences.';
  static const String teamAccountOverline = 'COMPTE ÉQUIPE';
  static const String myAccountOverline = 'MON COMPTE';
  static const String myInfo = 'Mes informations';
  static const String myInfoHint = 'Voir et modifier mon profil';
  static const String passwordSecurity = 'Mot de passe et sécurité';
  static const String passwordSecurityHint = 'Protéger l\'accès à mon compte';
  static const String preferencesOverline = 'PRÉFÉRENCES';
  static const String notifications = 'Notifications';
  static const String notificationsHint = 'Gérer les alertes et rappels';
  static const String appLanguage = 'Langue de l\'application';
  static const String french = 'Français';
  static const String helpOverline = 'AIDE & ASSISTANCE';
  static const String contactSupport = 'Contacter le support';
  static const String contactSupportHint = 'Échanger avec l\'équipe Eventix';
  static const String helpCenter = 'Centre d\'aide';
  static const String helpCenterHint = 'Guides et questions fréquentes';
  static const String accessProblem = 'Un problème d\'accès ?';
  static const String accessProblemHint = 'Signaler un souci de connexion';
  static const String logout = 'Se déconnecter';
  static const String cameraUnavailable =
      'Caméra indisponible.\nAutorisez l\'accès à la caméra dans les réglages du téléphone.';

  // Nouvel événement
  static const String back = 'Retour';
  static const String newEventTitle = 'Nouvel événement';
  static const String stepInfos = 'Infos';
  static const String stepTickets = 'Billets';
  static const String stepPayment = 'Paiement';
  static const String stepReview = 'Vérifier';
  static const String eventInfoTitle = 'Les infos de l\'événement';
  static const String eventPhotoLabel = 'Photo de l\'événement *';
  static const String editPhoto = 'Modifier';
  static const String eventPhotoHint =
      'Choisissez une image qui représente l\'événement.';
  static const String eventNameLabel = 'Libellé de l\'événement *';
  static const String eventNameHint = 'Dakar en scène';
  static const String eventDateLabel = 'Date *';
  static const String eventDateHint = 'Choisir';
  static const String eventTimeLabel = 'Heure';
  static const String eventTimeHint = '--:--';
  static const String eventVenueLabel = 'Lieu *';
  static const String eventVenueHint = 'Grand Théâtre · Dakar';
  static const String eventCapacityLabel = 'Nombre total de places *';
  static const String eventCapacityHint = '300';
  static const String eventCapacitySuffix = 'places';
  static const String continueLabel = 'Continuer';

  // Nouvel événement : billets
  static const String ticketTypesTitle = 'Vos types de tickets';
  static const String ticketTypesSubtitle =
      'Un prix et un quota pour chaque catégorie.';
  static const String totalCapacityOverline = 'CAPACITÉ TOTALE';
  static const String placesSuffix = 'places';
  static const String remainingPlaceOne = 'restante';
  static const String remainingPlaceMany = 'restantes';
  static const String placesAssigned = 'places attribuées';
  static const String ticketOne = 'ticket';
  static const String ticketMany = 'tickets';
  static const String currency = 'F CFA';
  static const String editTicketType = 'Modifier ce type de ticket';
  static const String addTicketType = 'Ajouter un type de ticket';
  static const String quotaNote =
      'Le total des quotas ne peut pas dépasser\nles {places} places de l\'événement.';
  static const String configurePayments = 'Configurer les paiements';

  // Nouvel événement : type de ticket
  static const String ticketTypeScreenTitle = 'Type de ticket';
  static const String ticketTypeTitle = 'Un ticket, ses conditions.';
  static const String ticketTypeSubtitle =
      'Ajoutez une catégorie à votre événement.';
  static const String ticketNameLabel = 'Libellé du type de ticket *';
  static const String ticketNameHint = 'VIP';
  static const String ticketPriceLabel = 'Prix unitaire *';
  static const String ticketPriceHint = '10 000';
  static const String ticketQuotaLabel = 'Nombre de tickets *';
  static const String ticketQuotaHint = '20';
  static const String maxAvailable = 'Maximum disponible : ';
  static const String oneTicketOnePlace = '1 ticket = 1 place.';
  static const String afterThisAddOverline = 'APRÈS CET AJOUT';
  static const String overCapacity = 'Dépasse la capacité de l\'événement';
  static const String saveTicketType = 'Enregistrer le type';

  // Nouvel événement : paiement
  static const String paymentTitle = 'Recevoir les paiements';
  static const String paymentSubtitle =
      'Activez un ou plusieurs canaux, puis indiquez le numéro de réception pour chacun.';
  static const String wave = 'Wave';
  static const String orangeMoney = 'Orange Money';
  static const String freeMoney = 'Free Money';
  static const String receptionNumberLabel = 'Numéro de réception *';
  static const String enableToAddNumber = 'Activer pour ajouter un numéro';
  static const String paymentNoteTitle = 'Au moins un canal est requis.';
  static const String paymentNoteMessage =
      'Les numéros renseignés servent à recevoir les paiements de cet événement.';
  static const String reviewEvent = 'Vérifier l\'événement';

  // Nouvel événement : vérifier
  static const String reviewTitle = 'Tout est prêt ?';
  static const String reviewSubtitle =
      'Vérifiez les détails avant de créer l\'événement.';
  static const String notProvided = 'Non renseigné';
  static const String totalCapacity = 'Capacité totale';
  static const String placeOne = 'place';
  static const String ticketingOverline = 'BILLETTERIE';
  static const String typeOne = 'type';
  static const String typeMany = 'types';
  static const String capacityFullyAssigned =
      'Répartition complète de la capacité.';
  static const String unassignedPlaceOne = 'place non attribuée';
  static const String unassignedPlaceMany = 'places non attribuées';
  static const String paymentReceptionOverline = 'RÉCEPTION DES PAIEMENTS';
  static const String edit = 'Modifier';
  static const String noPaymentChannel = 'Aucun canal activé';
  static const String createEvent = 'Créer l\'événement';

  // Nouvel événement : conditions de création
  static const String percent = ' %';
  static const String close = 'Fermer';
  static const String commissionTitle =
      'Conditions de création\nd\'un événement';
  static const String commissionIntro = 'Une commission de ';
  static const String commissionOutro =
      ' sera appliquée sur le prix de chaque ticket vendu pour cet événement.';
  static const String example = 'Exemple :';
  static const String forATicketAt = 'Pour un ticket à ';
  static const String commissionLabel = 'Commission : ';
  static const String commissionNote =
      'Vous devez accepter ces conditions pour confirmer la création de votre événement.';
  static const String acceptAndCreate = 'Accepter et créer l\'événement';
  static const String cancel = 'Annuler';

  // Dates
  static const List<String> months = [
    'janvier',
    'février',
    'mars',
    'avril',
    'mai',
    'juin',
    'juillet',
    'août',
    'septembre',
    'octobre',
    'novembre',
    'décembre',
  ];

  static const List<String> monthsShort = [
    'janv.',
    'févr.',
    'mars',
    'avr.',
    'mai',
    'juin',
    'juil.',
    'août',
    'sept.',
    'oct.',
    'nov.',
    'déc.',
  ];

  /// Séparateur des infos sur une même ligne (« 24 juin · 20:30 »).
  static const String dot = ' · ';

  // Page introuvable
  static const String notFoundTitle = 'Page introuvable';
  static const String notFoundMessage =
      'Cette page n\'existe pas ou a été déplacée.';
  static const String backHome = 'Revenir à l\'accueil';
}
