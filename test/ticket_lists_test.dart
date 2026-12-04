import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventix_org/core/constants/constants.dart';
import 'package:eventix_org/features/events/data/events_mock.dart';
import 'package:eventix_org/features/events/data/models/ticket_type.dart';
import 'package:eventix_org/features/scan/data/models/paid_ticket.dart';
import 'package:eventix_org/features/scan/data/scan_session.dart';
import 'package:eventix_org/features/scan/presentation/screens/paid_tickets_screen.dart';
import 'package:eventix_org/features/scan/presentation/screens/scanned_tickets_screen.dart';

const _standard = TicketType(name: 'Standard', price: 2000, quota: 1);
const _vip = TicketType(name: 'VIP', price: 10000, quota: 1);

ScanSession _session() => ScanSession(
  gate: AppStrings.mainGate,
  fallbackTypes: const [_standard],
  tickets: {
    'nuit-electrique': [
      PaidTicket(
        number: 'NE-2406-00842',
        holder: 'Awa Ndiaye',
        type: _standard,
        scannedAt: DateTime(2027, 6, 24, 20, 42),
      ),
      const PaidTicket(
        number: 'NE-2406-00843',
        holder: 'Moussa Sow',
        type: _vip,
      ),
    ],
  },
);

void _phoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

void main() {
  final event = linkedEventsMock.first;

  test('un QR valide le prochain billet à scanner de la liste', () {
    final session = _session()
      ..scan(event, 'QR-1', now: DateTime(2027, 6, 24, 20, 50));

    expect(session.current!.ticketNumber, 'NE-2406-00843');
    expect(session.scannedTickets(event).first.holder, 'Moussa Sow');
    expect(session.entries(event), event.entryCount + 1);

    // Liste épuisée : le billet suivant est inventé et ajouté à la liste
    session.scan(event, 'QR-2');
    expect(session.tickets(event), hasLength(3));
    expect(session.tickets(event).last.holder, isEmpty);
  });

  testWidgets('Billets payés : compteurs, filtres et recherche', (
    tester,
  ) async {
    _phoneSize(tester);
    final session = _session();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PaidTicketsScreen(
            event: event,
            tickets: session.tickets(event),
            entries: session.entries(event),
            onChangeEvent: () {},
            now: DateTime(2027, 6, 24, 20, 42),
          ),
        ),
      ),
    );

    expect(find.text('Tous (240)'), findsOneWidget);
    expect(find.text('À scanner (64)'), findsOneWidget);
    expect(find.text('Scannés (176)'), findsOneWidget);
    expect(find.text('Scanné · 20:42'), findsOneWidget);
    expect(find.text('2 billets affichés sur 240'), findsOneWidget);
    expect(find.text('À jour · 20:42'), findsOneWidget);

    await tester.tap(find.text('À scanner (64)'));
    await tester.pump();
    expect(find.text('Awa Ndiaye'), findsNothing);
    expect(find.text('Moussa Sow'), findsOneWidget);

    await tester.tap(find.text('Tous (240)'));
    await tester.enterText(find.byType(TextField), '00842');
    await tester.pump();
    expect(find.text('Awa Ndiaye'), findsOneWidget);
    expect(find.text('Moussa Sow'), findsNothing);
    expect(find.text('1 billet affiché sur 240'), findsOneWidget);
  });

  testWidgets('Déjà scannés : progression et filtre par type', (tester) async {
    _phoneSize(tester);
    final session = _session()
      ..scan(event, 'QR-1', now: DateTime(2027, 6, 24, 20, 50));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ScannedTicketsScreen(
            event: event,
            scannedTickets: session.scannedTickets(event),
            typeNames: const ['Standard', 'VIP'],
            entries: session.entries(event),
            gate: AppStrings.mainGate,
            onChangeEvent: () {},
          ),
        ),
      ),
    );

    expect(find.text('/ 240 ${AppStrings.entriesSuffix}'), findsOneWidget);
    expect(find.text('74 %'), findsOneWidget);
    // Le plus récent en premier
    final moussa = tester.getTopLeft(find.text('Moussa Sow'));
    final awa = tester.getTopLeft(find.text('Awa Ndiaye'));
    expect(moussa.dy, lessThan(awa.dy));
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(
      find.text('177 entrées · ${AppStrings.duplicatesExcluded}'),
      findsOneWidget,
    );

    await tester.ensureVisible(find.text('VIP'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('VIP'));
    await tester.pump();
    expect(find.text('Awa Ndiaye'), findsNothing);
    expect(find.text('Moussa Sow'), findsOneWidget);
  });
}
