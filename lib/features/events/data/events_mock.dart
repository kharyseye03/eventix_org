import '../../../core/constants/constants.dart';
import 'models/event.dart';

// shortcut: événements fictifs, à remplacer par la liste renvoyée par l'API pour l'équipe connectée
final List<Event> linkedEventsMock = [
  Event(
    id: 'nuit-electrique',
    title: 'Nuit électrique',
    image: AppAssets.eventElectro,
    date: DateTime(2027, 6, 24, 20, 30),
    venue: 'Le Zénith',
    city: 'Paris',
    status: EventStatus.ongoing,
    paidCount: 240,
    entryCount: 176,
  ),
  Event(
    id: 'jazz-sous-les-etoiles',
    title: 'Jazz sous les étoiles',
    image: AppAssets.eventJazz,
    date: DateTime(2027, 6, 28),
    hasTime: false,
    venue: 'La Bellevilloise',
    city: 'Paris',
    status: EventStatus.upcoming,
    paidCount: 86,
    entryCount: 0,
  ),
];
