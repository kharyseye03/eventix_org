import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventix_org/core/constants/constants.dart';
import 'package:eventix_org/features/events/data/events_mock.dart';
import 'package:eventix_org/features/events/data/models/ticket_type.dart';
import 'package:eventix_org/features/scan/data/models/scan_result.dart';
import 'package:eventix_org/features/scan/data/scan_session.dart';
import 'package:eventix_org/features/scan/presentation/screens/scan_screen.dart';
import 'package:eventix_org/shared/widgets/app_tab_shell.dart';

ScanSession _session() => ScanSession(
  gate: AppStrings.mainGate,
  fallbackTypes: const [TicketType(name: 'Standard', price: 2000, quota: 200)],
);

void main() {
  final event = linkedEventsMock.first;

  testWidgets('scan : verdict, puis reprise et second passage bloqué', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    var changed = false;
    final session = _session();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListenableBuilder(
            listenable: session,
            builder: (context, _) => ScanScreen(
              event: event,
              entries: session.entries(event),
              result: session.current,
              onChangeEvent: () => changed = true,
              onCodeScanned: (code) =>
                  session.scan(event, code, now: DateTime(2027, 6, 24, 20, 42)),
              onResume: session.resume,
              // Fausse caméra : un bouton qui « lit » un QR
              cameraBuilder: (onCode) => Center(
                child: ElevatedButton(
                  onPressed: () => onCode('BILLET-123'),
                  child: const Text('lire'),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Nuit électrique'), findsOneWidget);
    expect(find.text('24 juin · Le Zénith, Paris'), findsOneWidget);
    expect(find.text('176'), findsOneWidget);
    expect(find.text('/ 240 ${AppStrings.entriesSuffix}'), findsOneWidget);
    expect(find.text(AppStrings.autoScan), findsOneWidget);

    // Premier passage : entrée autorisée, le compteur avance
    await tester.tap(find.text('lire'));
    await tester.pump();
    expect(find.text(AppStrings.entryAllowed), findsOneWidget);
    expect(find.text('NE-2406-00177'), findsOneWidget);
    expect(find.text('2 000 F CFA'), findsOneWidget);
    expect(find.text('Validé à 20:42 · Entrée principale'), findsOneWidget);
    expect(find.text('177 entrées validées · 63 restantes'), findsOneWidget);
    expect(find.text('lire'), findsNothing);

    await tester.tap(find.text(AppStrings.scanNext));
    await tester.pump();
    expect(find.text('177'), findsOneWidget);

    // Même QR relu : bloqué, avec l'heure du premier passage
    await tester.tap(find.text('lire'));
    await tester.pump();
    expect(find.text(AppStrings.alreadyScanned), findsOneWidget);
    expect(find.text('NE-2406-00177'), findsOneWidget);
    expect(find.text('Premier passage : 20:42'), findsOneWidget);
    expect(
      find.text('177 entrées validées · ${AppStrings.countUnchanged}'),
      findsOneWidget,
    );

    await tester.tap(find.text(AppStrings.resumeScan));
    await tester.pump();
    expect(find.text('lire'), findsOneWidget);

    await tester.tap(find.text(AppStrings.changeEvent));
    expect(changed, isTrue);
  });

  test('chaque événement a ses propres billets validés', () {
    final session = _session()..scan(event, 'A');
    final other = linkedEventsMock.last;
    session.scan(other, 'A');

    expect(session.current!.outcome, ScanOutcome.accepted);
    expect(session.validatedCount(event), 1);
    expect(session.entries(other), other.entryCount + 1);
  });

  testWidgets('la barre du bas propose les quatre onglets', (tester) async {
    int? tapped;
    await tester.pumpWidget(
      MaterialApp(
        home: AppTabShell(
          currentIndex: 0,
          onTabSelected: (index) => tapped = index,
          child: const SizedBox(),
        ),
      ),
    );

    for (final label in [
      AppStrings.tabScan,
      AppStrings.tabPaidTickets,
      AppStrings.tabScanned,
      AppStrings.tabProfile,
    ]) {
      expect(find.text(label), findsOneWidget);
    }

    await tester.tap(find.text(AppStrings.tabProfile));
    expect(tapped, 3);
  });
}
