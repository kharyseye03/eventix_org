import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventix_org/core/constants/constants.dart';
import 'package:eventix_org/features/auth/data/password_policy.dart';
import 'package:eventix_org/features/auth/presentation/screens/create_password_screen.dart';
import 'package:eventix_org/features/auth/presentation/screens/login_screen.dart';
import 'package:eventix_org/features/auth/presentation/screens/otp_screen.dart';
import 'package:eventix_org/features/auth/presentation/screens/signup_screen.dart';
import 'package:eventix_org/main.dart';
import 'package:eventix_org/shared/widgets/app_logo.dart';
import 'package:eventix_org/shared/widgets/picker_field.dart';

void main() {
  testWidgets('Le splash affiche le logo puis mène à la connexion', (
    tester,
  ) async {
    await tester.pumpWidget(const EventixOrgApp());
    await tester.pump();

    expect(find.byType(AppLogo), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);

    await tester.pump(AppDurations.splash);
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  group('Connexion', () {
    Future<void> pumpLogin(WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(onLoggedIn: () {}, onCreateAccount: () {}),
        ),
      );
      await tester.pumpAndSettle();
    }

    FilledButton loginButton(WidgetTester tester) =>
        tester.widget<FilledButton>(find.byType(FilledButton));

    testWidgets(
      'le bouton reste inactif tant que le formulaire est incomplet',
      (tester) async {
        await pumpLogin(tester);
        expect(loginButton(tester).onPressed, isNull);

        await tester.enterText(find.byType(TextField).first, '771234567');
        await tester.pump();
        expect(loginButton(tester).onPressed, isNull);

        await tester.enterText(find.byType(TextField).last, 'secret');
        await tester.pump();
        expect(loginButton(tester).onPressed, isNotNull);
      },
    );

    testWidgets('le numéro est espacé pendant la saisie', (tester) async {
      await pumpLogin(tester);
      await tester.enterText(find.byType(TextField).first, '771234567');
      await tester.pump();

      expect(find.text('77 123 45 67'), findsOneWidget);
    });

    testWidgets('le mot de passe peut être affiché puis masqué', (
      tester,
    ) async {
      await pumpLogin(tester);
      EditableText password() =>
          tester.widget<EditableText>(find.byType(EditableText).last);

      expect(password().obscureText, isTrue);
      await tester.tap(find.byTooltip(AppStrings.showPassword));
      await tester.pump();
      expect(password().obscureText, isFalse);
    });
  });

  testWidgets('Inscription : du numéro au code de vérification', (
    tester,
  ) async {
    // Taille d'un téléphone : le pied de page doit être visible pour être touché
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const EventixOrgApp());
    await tester.pump(AppDurations.splash);
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.createAccount));
    await tester.pumpAndSettle();
    expect(find.byType(SignupScreen), findsOneWidget);

    FilledButton button() =>
        tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button().onPressed, isNull);

    await tester.enterText(find.byType(TextField), '771234500');
    await tester.pump();
    await tester.tap(find.text(AppStrings.receiveCode));
    await tester.pumpAndSettle();

    expect(find.byType(OtpScreen), findsOneWidget);
    expect(find.text('+221 77 ••• •• 00'), findsOneWidget);
    expect(button().onPressed, isNull);

    await tester.enterText(find.byType(TextField), '248610');
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(button().onPressed, isNotNull);

    // « Modifier le numéro » ramène à la saisie du numéro
    await tester.tap(find.text(AppStrings.editPhone));
    await tester.pumpAndSettle();
    expect(find.byType(SignupScreen), findsOneWidget);

    // On revient au code, puis on le valide : place au mot de passe
    await tester.tap(find.text(AppStrings.receiveCode));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '248610');
    await tester.pump();
    await tester.tap(find.text(AppStrings.verifyCode));
    await tester.pumpAndSettle();

    expect(find.byType(CreatePasswordScreen), findsOneWidget);
    expect(find.byType(CreatePasswordScreen), findsOneWidget);
    expect(button().onPressed, isNull);

    // Mot de passe trop court : le bouton reste inactif
    await tester.enterText(find.byType(TextField).first, 'eventix');
    await tester.enterText(find.byType(TextField).last, 'eventix');
    await tester.pump();
    expect(button().onPressed, isNull);

    await tester.enterText(find.byType(TextField).first, 'eventix2026ok');
    await tester.enterText(find.byType(TextField).last, 'eventix2026ok');
    await tester.pump();
    expect(button().onPressed, isNotNull);

    await tester.tap(find.text(AppStrings.createMyAccount));
    await tester.pumpAndSettle();
    expect(find.byType(CreatePasswordScreen), findsNothing);
    // Après la création du compte : choix de l'événement à contrôler
    expect(find.text(AppStrings.eventsTitle), findsOneWidget);

    // « Ajouter un événement » ouvre la page « Vos événements »
    await tester.tap(find.text(AppStrings.addEvent));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.emptyEventsTitle), findsOneWidget);

    FilledButton bottomButton() =>
        tester.widget<FilledButton>(find.byType(FilledButton).last);

    // Infos : « Continuer » attend le libellé, la date et le lieu
    Future<void> fillInfos() async {
      expect(bottomButton().onPressed, isNull);
      await tester.enterText(find.byType(TextField).at(0), 'Dakar en scène');
      await tester.enterText(find.byType(TextField).at(1), 'Grand Théâtre');
      await tester.tap(find.byType(PickerField).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(bottomButton().onPressed, isNotNull);
    }

    // Paiement : « Vérifier » attend un canal et un numéro valide
    Future<void> fillPayment() async {
      expect(bottomButton().onPressed, isNull);
      await tester.tap(find.text(AppStrings.wave));
      await tester.pump();
      await tester.enterText(find.byType(TextFormField), '771234501');
      await tester.pump();
      expect(bottomButton().onPressed, isNotNull);
    }

    // Puis son bouton ouvre la création d'événement
    await tester.tap(find.text(AppStrings.addEvent));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.eventInfoTitle), findsOneWidget);
    await fillInfos();

    // « Continuer » mène aux types de tickets
    await tester.tap(find.text(AppStrings.continueLabel));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.ticketTypesTitle), findsOneWidget);

    // « Modifier » ouvre le formulaire pré-rempli ; « Enregistrer » y ramène
    await tester.tap(find.byTooltip(AppStrings.editTicketType).first);
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.ticketTypeTitle), findsOneWidget);
    expect(find.text('Standard'), findsOneWidget);
    await tester.tap(find.text(AppStrings.saveTicketType));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.ticketTypesTitle), findsOneWidget);

    // Paiement puis Vérifier ; « Modifier » ramène au paiement
    await tester.tap(find.text(AppStrings.configurePayments));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.paymentTitle), findsOneWidget);
    await fillPayment();
    await tester.tap(find.text(AppStrings.reviewEvent));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.reviewTitle), findsOneWidget);
    await tester.ensureVisible(find.text(AppStrings.edit));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.edit));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.paymentTitle), findsOneWidget);
    await tester.tap(find.byTooltip(AppStrings.back));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.ticketTypesTitle), findsOneWidget);

    await tester.tap(find.byTooltip(AppStrings.back));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.eventInfoTitle), findsOneWidget);

    await tester.tap(find.byTooltip(AppStrings.back));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.emptyEventsTitle), findsOneWidget);

    // Création complète (brouillon vierge) : les conditions acceptées ouvrent
    // le Scan du nouvel événement
    await tester.tap(find.text(AppStrings.addEvent));
    await tester.pumpAndSettle();
    await fillInfos();
    await tester.tap(find.text(AppStrings.continueLabel));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.configurePayments));
    await tester.pumpAndSettle();
    await fillPayment();
    for (final step in [
      AppStrings.reviewEvent,
      AppStrings.createEvent,
      AppStrings.acceptAndCreate,
    ]) {
      await tester.tap(find.text(step));
      await tester.pumpAndSettle();
    }
    expect(find.text('Dakar en scène'), findsOneWidget);
    expect(find.text(AppStrings.entryAllowed), findsOneWidget);
    expect(find.text('2 000 F CFA'), findsOneWidget);
  });

  group('Règles du mot de passe', () {
    test('12 caractères minimum', () {
      expect(PasswordPolicy.hasMinLength('abcdefghij1'), isFalse);
      expect(PasswordPolicy.hasMinLength('abcdefghij12'), isTrue);
    });

    test('au moins une lettre et un chiffre', () {
      expect(PasswordPolicy.hasLetterAndDigit('abcdefghijkl'), isFalse);
      expect(PasswordPolicy.hasLetterAndDigit('123456789012'), isFalse);
      expect(PasswordPolicy.hasLetterAndDigit('éèàçù1'), isTrue);
    });

    test('les deux saisies doivent correspondre, et pas à vide', () {
      expect(PasswordPolicy.matches('', ''), isFalse);
      expect(PasswordPolicy.matches('abc', 'abd'), isFalse);
      expect(PasswordPolicy.matches('abc', 'abc'), isTrue);
    });
  });
}
