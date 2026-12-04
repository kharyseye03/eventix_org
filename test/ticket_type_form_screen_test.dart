import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventix_org/core/constants/constants.dart';
import 'package:eventix_org/features/events/data/models/ticket_type.dart';
import 'package:eventix_org/features/events/presentation/screens/ticket_type_form_screen.dart';
import 'package:eventix_org/shared/formatters/price_formatter.dart';

void main() {
  Future<List<TicketType>> pumpForm(
    WidgetTester tester, {
    TicketType? initial,
  }) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final saved = <TicketType>[];
    await tester.pumpWidget(
      MaterialApp(
        home: TicketTypeFormScreen(
          initial: initial,
          capacity: 300,
          assignedByOthers: 280,
          onBack: () {},
          onSave: saved.add,
        ),
      ),
    );
    return saved;
  }

  testWidgets('le maximum et le total suivent la saisie', (tester) async {
    final saved = await pumpForm(tester);

    expect(find.textContaining('20 tickets.'), findsOneWidget);
    expect(find.text('280 / 300 ${AppStrings.placesAssigned}'), findsOneWidget);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'VIP');
    await tester.enterText(fields.at(1), '10000');
    await tester.enterText(fields.at(2), '20');
    await tester.pump();

    expect(tester.widget<TextField>(fields.at(1)).controller!.text, '10 000');
    expect(find.text('300 / 300 ${AppStrings.placesAssigned}'), findsOneWidget);
    expect(find.byIcon(Icons.check_box_rounded), findsOneWidget);

    FilledButton save() =>
        tester.widget<FilledButton>(find.byType(FilledButton));

    // Au-delà de la capacité : l'alerte remplace la coche, et on ne peut pas enregistrer
    await tester.enterText(fields.at(2), '21');
    await tester.pump();
    expect(find.byIcon(Icons.error_rounded), findsOneWidget);
    expect(save().onPressed, isNull);

    await tester.enterText(fields.at(2), '20');
    await tester.pump();
    await tester.tap(find.text(AppStrings.saveTicketType));
    expect(saved.single.name, 'VIP');
    expect(saved.single.price, 10000);
    expect(saved.single.quota, 20);
  });

  testWidgets('en modification, les champs sont pré-remplis', (tester) async {
    await pumpForm(
      tester,
      initial: const TicketType(name: 'Premium', price: 5000, quota: 20),
    );

    expect(find.text('Premium'), findsOneWidget);
    expect(find.text('5 000'), findsOneWidget);
    expect(find.text('300 / 300 ${AppStrings.placesAssigned}'), findsOneWidget);
  });

  test('saisie groupée relue en entier', () {
    expect(parseGroupedInt('10 000'), 10000);
    expect(parseGroupedInt(''), 0);
    expect(groupThousands(1250000), '1 250 000');
  });
}
