import 'package:flutter/foundation.dart';

import '../../events/data/models/event.dart';
import '../../events/data/models/ticket_type.dart';
import 'models/paid_ticket.dart';
import 'models/scan_result.dart';

/// Contrôle des billets pendant la session : billets payés, entrées validées
/// et verdict du dernier scan, partagés par les onglets du contrôle.
class ScanSession extends ChangeNotifier {
  ScanSession({
    required this.gate,
    required this.fallbackTypes,
    Map<String, List<PaidTicket>> tickets = const {},
  }) : _tickets = {
         for (final entry in tickets.entries) entry.key: List.of(entry.value),
       };

  final String gate;

  /// Types des billets inventés quand la liste fictive est épuisée.
  final List<TicketType> fallbackTypes;

  // Billets connus, par id d'événement
  final Map<String, List<PaidTicket>> _tickets;

  // Billet validé pour chaque QR déjà lu, par id d'événement
  final Map<String, Map<String, String>> _codes = {};

  /// Dernier résultat, affiché tant que le contrôleur ne relance pas le scan.
  ScanResult? current;

  /// Billets connus de [event], dans l'ordre de la liste.
  List<PaidTicket> tickets(Event event) =>
      List.unmodifiable(_tickets[event.id] ?? const []);

  /// Billets scannés de [event], le plus récent en premier.
  List<PaidTicket> scannedTickets(Event event) =>
      tickets(event).where((t) => t.scannedAt != null).toList()
        ..sort((a, b) => b.scannedAt!.compareTo(a.scannedAt!));

  /// Entrées validées pendant cette session pour [event].
  int validatedCount(Event event) => _codes[event.id]?.length ?? 0;

  /// Entrées totales de [event] : celles déjà connues plus celles de la session.
  int entries(Event event) => event.entryCount + validatedCount(event);

  void scan(Event event, String code, {DateTime? now}) {
    final list = _tickets.putIfAbsent(event.id, () => []);
    final codes = _codes.putIfAbsent(event.id, () => {});
    final knownNumber = codes[code];

    if (knownNumber != null) {
      final ticket = list.firstWhere((t) => t.number == knownNumber);
      current = _result(ScanOutcome.alreadyScanned, ticket);
    } else {
      // Le QR porte la référence d'un billet connu, sinon on prend le prochain à scanner
      var index = list.indexWhere(
        (t) => t.number == code && t.scannedAt == null,
      );
      if (index == -1) index = list.indexWhere((t) => t.scannedAt == null);
      if (index == -1) {
        list.add(_inventTicket(event, code));
        index = list.length - 1;
      }
      final ticket = list[index].scanned(now ?? DateTime.now());
      list[index] = ticket;
      codes[code] = ticket.number;
      current = _result(ScanOutcome.accepted, ticket);
    }
    notifyListeners();
  }

  /// Ajoute à [event] un billet vendu, avec une référence générée, et le renvoie.
  /// Sans [type], le billet prend le premier type de secours.
  PaidTicket addTicket(Event event, {TicketType? type, String holder = ''}) {
    final list = _tickets.putIfAbsent(event.id, () => []);
    final ticket = PaidTicket(
      number: _ticketNumber(event, list.length + 1),
      holder: holder,
      type: type ?? fallbackTypes.first,
    );
    list.add(ticket);
    notifyListeners();
    return ticket;
  }

  void resume() {
    current = null;
    notifyListeners();
  }

  ScanResult _result(ScanOutcome outcome, PaidTicket ticket) => ScanResult(
    outcome: outcome,
    ticketNumber: ticket.number,
    ticketType: ticket.type,
    firstScanAt: ticket.scannedAt!,
    gate: gate,
  );

  PaidTicket _inventTicket(Event event, String code) => PaidTicket(
    number: _ticketNumber(event, entries(event) + 1),
    holder: '',
    // Le contenu du QR choisit toujours le même type pour un même billet
    type: fallbackTypes[code.hashCode.abs() % fallbackTypes.length],
  );

  /// « Nuit électrique », 24 juin, 842e billet → « NE-2406-00842 ».
  static String _ticketNumber(Event event, int sequence) {
    final initials = event.title
        .split(' ')
        .where((word) => word.isNotEmpty)
        .map((word) => _withoutAccent(word[0]).toUpperCase())
        .join();
    final day = event.date.day.toString().padLeft(2, '0');
    final month = event.date.month.toString().padLeft(2, '0');
    return '$initials-$day$month-${sequence.toString().padLeft(5, '0')}';
  }

  /// « é » → « e » : les numéros de billet restent en lettres simples.
  static String _withoutAccent(String letter) {
    const accented = 'àâäéèêëîïôöùûüçÀÂÄÉÈÊËÎÏÔÖÙÛÜÇ';
    const plain = 'aaaeeeeiioouuucAAAEEEEIIOOUUUC';
    final index = accented.indexOf(letter);
    return index == -1 ? letter : plain[index];
  }
}
