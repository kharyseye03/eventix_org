import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventix_org/core/constants/constants.dart';
import 'package:eventix_org/features/events/data/models/new_event_draft.dart';
import 'package:eventix_org/features/events/presentation/screens/create_event_info_screen.dart';
import 'package:eventix_org/shared/formatters/date_formatter.dart';
import 'package:eventix_org/shared/widgets/picker_field.dart';

void main() {
  testWidgets('la date choisie dans le calendrier s\'affiche en français', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    var continued = false;
    final draft = NewEventDraft(initialCapacity: 300, initialTypes: const []);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fr'),
        supportedLocales: const [Locale('fr')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: CreateEventInfoScreen(
          draft: draft,
          onBack: () {},
          onEditPhoto: () {},
          onContinue: () => continued = true,
        ),
      ),
    );

    expect(find.text(AppStrings.stepInfos), findsOneWidget);
    expect(find.text(AppStrings.eventDateHint), findsOneWidget);

    // Le calendrier s'ouvre sur aujourd'hui : on valide tel quel
    await tester.tap(find.byType(PickerField).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(find.text(formatShortDate(DateTime.now())), findsOneWidget);
    expect(draft.date, DateUtils.dateOnly(DateTime.now()));

    // La saisie part dans le brouillon, relu à l'étape « Vérifier »
    await tester.enterText(find.byType(TextField).first, ' Dakar en scène ');
    await tester.enterText(find.byType(TextField).last, '250');
    expect(draft.name, 'Dakar en scène');
    expect(draft.capacity, 250);

    // Le lieu manque encore : « Continuer » reste inactif
    await tester.tap(find.text(AppStrings.continueLabel));
    expect(continued, isFalse);

    await tester.enterText(find.byType(TextField).at(1), 'Grand Théâtre');
    await tester.pump();
    await tester.tap(find.text(AppStrings.continueLabel));
    expect(continued, isTrue);
  });

  test('format court de la date', () {
    expect(formatShortDate(DateTime(2026, 12, 18)), '18 déc. 2026');
  });
}
