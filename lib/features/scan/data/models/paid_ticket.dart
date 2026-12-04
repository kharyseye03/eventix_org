import '../../../events/data/models/ticket_type.dart';

/// Billet payé d'un événement, avec son passage à l'entrée s'il a eu lieu.
class PaidTicket {
  const PaidTicket({
    required this.number,
    required this.holder,
    required this.type,
    this.scannedAt,
  });

  /// Référence imprimée sur le billet (« NE-2406-00842 »).
  final String number;

  /// Nom de l'acheteur.
  final String holder;
  final TicketType type;

  /// Heure de l'entrée validée ; null tant que le billet n'est pas scanné.
  final DateTime? scannedAt;

  PaidTicket scanned(DateTime at) =>
      PaidTicket(number: number, holder: holder, type: type, scannedAt: at);
}
