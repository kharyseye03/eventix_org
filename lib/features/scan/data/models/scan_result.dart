import '../../../events/data/models/ticket_type.dart';

/// Verdict du contrôle d'un billet.
enum ScanOutcome { accepted, alreadyScanned }

/// Résultat affiché après la lecture d'un QR.
class ScanResult {
  const ScanResult({
    required this.outcome,
    required this.ticketNumber,
    required this.ticketType,
    required this.firstScanAt,
    required this.gate,
  });

  final ScanOutcome outcome;
  final String ticketNumber;
  final TicketType ticketType;

  /// Heure du premier passage (celui qui a validé l'entrée).
  final DateTime firstScanAt;

  /// Porte où le billet a été validé la première fois.
  final String gate;
}
