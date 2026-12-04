import 'package:flutter/material.dart';

import '../../../../shared/formatters/senegal_phone_formatter.dart';

import 'event.dart';
import 'payment_channel.dart';
import 'ticket_type.dart';

/// Événement en cours de création, partagé par les quatre étapes.
class NewEventDraft extends ChangeNotifier {
  NewEventDraft({required this.initialCapacity, required this.initialTypes}) {
    reset();
  }

  /// Valeurs de départ, remises à chaque nouvelle création.
  final int initialCapacity;
  final List<TicketType> initialTypes;

  String name = '';
  DateTime? date;
  TimeOfDay? time;
  String venue = '';
  int capacity = 0;
  List<TicketType> ticketTypes = [];

  /// Canaux activés et leur numéro de réception (chiffres seuls).
  Map<PaymentChannel, String> payments = {};

  int get assigned => ticketTypes.fold(0, (sum, type) => sum + type.quota);

  /// Étape Infos : les champs marqués * sont remplis (l'heure reste facultative).
  bool get hasRequiredInfo =>
      name.isNotEmpty && date != null && venue.isNotEmpty && capacity > 0;

  /// Étape Billets : au moins un type, sans dépasser la capacité.
  bool get hasValidTickets => ticketTypes.isNotEmpty && assigned <= capacity;

  /// Étape Paiement : au moins un canal, et un numéro valide pour chacun.
  bool get hasValidPayments =>
      payments.isNotEmpty && payments.values.every(isValidSenegalMobile);

  /// Événement créé à partir du brouillon ; [fallbackTitle] si le nom est vide.
  Event toEvent({
    required String id,
    required String image,
    required String fallbackTitle,
    required DateTime today,
    int paidCount = 0,
  }) {
    final day = date ?? today;
    return Event(
      id: id,
      title: name.isEmpty ? fallbackTitle : name,
      image: image,
      date: DateTime(
        day.year,
        day.month,
        day.day,
        time?.hour ?? 0,
        time?.minute ?? 0,
      ),
      hasTime: time != null,
      venue: venue,
      city: '',
      status: EventStatus.upcoming,
      paidCount: paidCount,
      entryCount: 0,
    );
  }

  void reset() {
    name = '';
    date = null;
    time = null;
    venue = '';
    capacity = initialCapacity;
    ticketTypes = List.of(initialTypes);
    payments = {};
    notifyListeners();
  }

  /// Remplace [previous] par [type], ou ajoute [type] si [previous] est null.
  void saveTicketType(TicketType? previous, TicketType type) {
    final index = ticketTypes.indexWhere((t) => identical(t, previous));
    if (index == -1) {
      ticketTypes.add(type);
    } else {
      ticketTypes[index] = type;
    }
    notifyListeners();
  }

  void togglePayment(PaymentChannel channel) {
    if (payments.remove(channel) == null) payments[channel] = '';
    notifyListeners();
  }

  void setPaymentNumber(PaymentChannel channel, String digits) {
    payments[channel] = digits;
    notifyListeners();
  }
}
