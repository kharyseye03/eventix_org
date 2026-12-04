import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventix_org/core/constants/constants.dart';
import 'package:eventix_org/features/events/data/models/ticket_type.dart';
import 'package:eventix_org/features/events/data/new_event_mock.dart';
import 'package:eventix_org/features/events/presentation/screens/create_event_tickets_screen.dart';
import 'package:eventix_org/shared/formatters/price_formatter.dart';

void main() {
  testWidgets('les places attribuées et restantes suivent les quotas', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final edited = <TicketType>[];
    var continued = false;
    await tester.pumpWidget(
      MaterialApp(
        home: CreateEventTicketsScreen(
          capacity: newEventCapacityMock,
          ticketTypes: newEventTicketTypesMock,
          onBack: () {},
          onEditTicketType: edited.add,
          onAddTicketType: () {},
          onContinue: () => continued = true,
        ),
      ),
    );

    expect(find.text('300 places'), findsOneWidget);
    expect(find.text('20 restantes'), findsOneWidget);
    expect(find.text('280 / 300 ${AppStrings.placesAssigned}'), findsOneWidget);
    expect(find.text('2 000 F CFA'), findsOneWidget);
    expect(find.text('200 tickets'), findsOneWidget);

    await tester.tap(find.byTooltip(AppStrings.editTicketType).last);
    expect(edited.single.name, 'Premium');

    await tester.tap(find.text(AppStrings.configurePayments));
    expect(continued, isTrue);
  });

  test('prix groupés par milliers', () {
    expect(formatPrice(500), '500 F CFA');
    expect(formatPrice(2000), '2 000 F CFA');
    expect(formatPrice(1250000), '1 250 000 F CFA');
  });
}
