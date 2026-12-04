import 'models/new_event_draft.dart';
import 'models/ticket_type.dart';

// shortcut: capacité et types de départ fictifs, et brouillon gardé en mémoire
// (perdu à la fermeture de l'app), à remplacer par l'API de création d'événement
const int newEventCapacityMock = 300;

const List<TicketType> newEventTicketTypesMock = [
  TicketType(name: 'Standard', price: 2000, quota: 200),
  TicketType(name: 'Premium', price: 5000, quota: 80),
];

final NewEventDraft newEventDraftMock = NewEventDraft(
  initialCapacity: newEventCapacityMock,
  initialTypes: newEventTicketTypesMock,
);
