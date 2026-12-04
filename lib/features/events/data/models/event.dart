import '../../../../core/constants/constants.dart';

/// Où en est un événement par rapport à aujourd'hui.
enum EventStatus {
  upcoming(AppStrings.statusUpcoming),
  ongoing(AppStrings.statusOngoing),
  past(AppStrings.statusPast);

  const EventStatus(this.label);

  final String label;
}

/// Un événement lié à l'équipe de l'organisateur.
class Event {
  const Event({
    required this.id,
    required this.title,
    required this.image,
    required this.date,
    required this.venue,
    required this.city,
    required this.status,
    required this.paidCount,
    required this.entryCount,
    this.hasTime = true,
  });

  final String id;
  final String title;

  /// Chemin de l'image (AppAssets).
  final String image;
  final DateTime date;

  /// false : seule la date est connue, l'heure n'est pas affichée.
  final bool hasTime;
  final String venue;
  final String city;

  // shortcut: statut fixé dans les données fictives, à calculer depuis la date
  // (ou à recevoir de l'API) quand elle sera branchée
  final EventStatus status;

  /// Billets payés.
  final int paidCount;

  /// Billets déjà scannés à l'entrée.
  final int entryCount;
}
