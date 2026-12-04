import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventix_org/core/constants/constants.dart';
import 'package:eventix_org/features/events/data/events_mock.dart';
import 'package:eventix_org/features/events/data/models/event.dart';
import 'package:eventix_org/features/events/presentation/screens/events_screen.dart';
import 'package:eventix_org/shared/formatters/count_formatter.dart';

/// Fait défiler la liste jusqu'au texte (le texte des tests est plus grand qu'à l'écran).
Future<void> showText(WidgetTester tester, String text) async {
  await tester.scrollUntilVisible(
    find.text(text),
    100,
    scrollable: find.byType(Scrollable).first,
  );
  expect(find.text(text), findsOneWidget);
}

void main() {
  Future<List<Event>> pumpEvents(
    WidgetTester tester,
    List<Event> events,
  ) async {
    // Taille d'un téléphone : toute la liste et les boutons tiennent à l'écran
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final scanned = <Event>[];
    await tester.pumpWidget(
      MaterialApp(
        home: EventsScreen(
          events: events,
          onOpenScan: scanned.add,
          onAddEvent: () {},
          onCreateEvent: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    return scanned;
  }

  testWidgets("sans événement, l'état vide s'affiche", (tester) async {
    await pumpEvents(tester, const []);

    expect(find.text(AppStrings.emptyEventsTitle), findsOneWidget);
    expect(find.text(AppStrings.emptyEventsHeading), findsOneWidget);
    expect(find.text(AppStrings.openScan), findsNothing);
  });

  testWidgets("l'événement en cours est sélectionné par défaut", (
    tester,
  ) async {
    final scanned = await pumpEvents(tester, linkedEventsMock);

    expect(find.text('Nuit électrique'), findsOneWidget);
    expect(find.text(AppStrings.selected), findsOneWidget);
    await showText(tester, '86 payés · 0 entrée');

    await tester.tap(find.text(AppStrings.openScan));
    expect(scanned.single.title, 'Nuit électrique');
  });

  testWidgets('toucher une carte change la sélection', (tester) async {
    final scanned = await pumpEvents(tester, linkedEventsMock);

    await showText(tester, 'Jazz sous les étoiles');
    await tester.tap(find.text('Jazz sous les étoiles'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.openScan));

    expect(scanned.single.title, 'Jazz sous les étoiles');
  });

  testWidgets('les onglets filtrent par statut', (tester) async {
    await pumpEvents(tester, linkedEventsMock);

    await tester.tap(find.text('${AppStrings.filterUpcoming} · 1'));
    await tester.pumpAndSettle();
    expect(find.text('Nuit électrique'), findsNothing);
    expect(find.text('Jazz sous les étoiles'), findsOneWidget);

    await tester.tap(find.text('${AppStrings.filterPast} · 0'));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.noEventInFilter), findsOneWidget);
  });

  test('0 et 1 restent au singulier', () {
    expect(formatCount(0, 'entrée', 'entrées'), '0 entrée');
    expect(formatCount(1, 'entrée', 'entrées'), '1 entrée');
    expect(formatCount(176, 'entrée', 'entrées'), '176 entrées');
  });
}
