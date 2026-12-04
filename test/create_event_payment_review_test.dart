import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventix_org/core/constants/constants.dart';
import 'package:eventix_org/features/events/data/commission.dart';
import 'package:eventix_org/features/events/data/models/new_event_draft.dart';
import 'package:eventix_org/features/events/data/models/payment_channel.dart';
import 'package:eventix_org/features/events/data/models/ticket_type.dart';
import 'package:eventix_org/features/events/presentation/screens/create_event_payment_screen.dart';
import 'package:eventix_org/features/events/presentation/screens/create_event_review_screen.dart';

NewEventDraft _draft() => NewEventDraft(
  initialCapacity: 300,
  initialTypes: const [
    TicketType(name: 'Standard', price: 2000, quota: 200),
    TicketType(name: 'Premium', price: 5000, quota: 80),
  ],
);

void _phoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

void main() {
  group('Brouillon', () {
    test('un type est ajouté, ou remplace celui qu\'on modifie', () {
      final draft = _draft();
      final premium = draft.ticketTypes.last;

      draft.saveTicketType(
        null,
        const TicketType(name: 'VIP', price: 10000, quota: 20),
      );
      draft.saveTicketType(
        premium,
        const TicketType(name: 'Premium', price: 6000, quota: 80),
      );

      expect(draft.ticketTypes.map((t) => t.name), [
        'Standard',
        'Premium',
        'VIP',
      ]);
      expect(draft.ticketTypes[1].price, 6000);
      expect(draft.assigned, 300);
    });

    test('reset repart des valeurs de départ', () {
      final draft = _draft()
        ..name = 'Test'
        ..saveTicketType(
          null,
          const TicketType(name: 'VIP', price: 1, quota: 1),
        )
        ..togglePayment(PaymentChannel.wave);
      draft.reset();

      expect(draft.name, isEmpty);
      expect(draft.ticketTypes, hasLength(2));
      expect(draft.payments, isEmpty);
    });
  });

  testWidgets('un canal coché demande son numéro', (tester) async {
    _phoneSize(tester);
    final draft = _draft();
    await tester.pumpWidget(
      MaterialApp(
        home: CreateEventPaymentScreen(
          draft: draft,
          onBack: () {},
          onContinue: () {},
        ),
      ),
    );

    expect(find.byType(TextFormField), findsNothing);
    expect(find.text(AppStrings.enableToAddNumber), findsNWidgets(3));

    await tester.tap(find.text(AppStrings.wave));
    await tester.pump();
    expect(find.byType(TextFormField), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '771234501');
    expect(draft.payments[PaymentChannel.wave], '771234501');
    expect(find.text('77 123 45 01'), findsOneWidget);

    // Décocher retire le canal du brouillon
    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();
    expect(draft.payments, isEmpty);
  });

  testWidgets('le récapitulatif reprend le brouillon', (tester) async {
    _phoneSize(tester);
    var editPayments = false;
    final draft = _draft()
      ..name = 'Dakar en scène'
      ..date = DateTime(2026, 12, 18)
      ..time = const TimeOfDay(hour: 20, minute: 0)
      ..venue = 'Grand Théâtre · Dakar'
      ..saveTicketType(
        null,
        const TicketType(name: 'VIP', price: 10000, quota: 20),
      )
      ..togglePayment(PaymentChannel.orangeMoney)
      ..setPaymentNumber(PaymentChannel.orangeMoney, '781234502')
      ..togglePayment(PaymentChannel.wave)
      ..setPaymentNumber(PaymentChannel.wave, '771234501');

    await tester.pumpWidget(
      MaterialApp(
        home: CreateEventReviewScreen(
          draft: draft,
          onBack: () {},
          onEditPayments: () => editPayments = true,
          onCreate: () {},
        ),
      ),
    );

    expect(find.text('Dakar en scène'), findsOneWidget);
    expect(find.text('18 déc. 2026 · 20:00'), findsOneWidget);
    expect(find.text('3 types'), findsOneWidget);
    expect(find.text('10 000 F CFA'), findsOneWidget);
    expect(find.text('300 tickets · 300 places'), findsOneWidget);
    expect(find.text(AppStrings.capacityFullyAssigned), findsOneWidget);

    // Le bloc paiements est en bas de la liste : on y descend d'abord
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();

    // Wave avant Orange Money, comme à l'étape Paiement
    final wave = tester.getTopLeft(find.text('Wave · +221 77 ••• •• 01'));
    final om = tester.getTopLeft(find.text('Orange Money · +221 78 ••• •• 02'));
    expect(wave.dy, lessThan(om.dy));

    await tester.tap(find.text(AppStrings.edit));
    expect(editPayments, isTrue);
  });

  testWidgets('« Créer » passe par les conditions de création', (tester) async {
    _phoneSize(tester);
    var created = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: CreateEventReviewScreen(
          draft: _draft(),
          onBack: () {},
          onEditPayments: () {},
          onCreate: () => created++,
        ),
      ),
    );

    Future<void> openDialog() async {
      await tester.tap(find.text(AppStrings.createEvent));
      await tester.pumpAndSettle();
    }

    // Exemple calculé sur le premier type (Standard à 2 000 F CFA)
    await openDialog();
    expect(find.text('Pour un ticket à 2 000 F CFA'), findsOneWidget);
    expect(find.text('Commission : 20 F CFA'), findsOneWidget);

    await tester.tap(find.text(AppStrings.cancel));
    await tester.pumpAndSettle();
    await openDialog();
    await tester.tap(find.byTooltip(AppStrings.close));
    await tester.pumpAndSettle();
    expect(created, 0);

    await openDialog();
    await tester.tap(find.text(AppStrings.acceptAndCreate));
    await tester.pumpAndSettle();
    expect(created, 1);
    expect(find.byType(Dialog), findsNothing);
  });

  test('commission de 1 %, arrondie au franc', () {
    expect(commissionFor(2000), 20);
    expect(commissionFor(10000), 100);
    expect(commissionFor(1550), 16);
  });
}
