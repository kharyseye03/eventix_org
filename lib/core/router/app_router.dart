import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants/constants.dart';
import '../../features/auth/presentation/screens/create_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/events/data/active_event_mock.dart';
import '../../features/events/data/events_mock.dart';
import '../../features/events/data/models/ticket_type.dart';
import '../../features/events/data/new_event_mock.dart';
import '../../features/events/presentation/screens/create_event_info_screen.dart';
import '../../features/events/presentation/screens/create_event_payment_screen.dart';
import '../../features/events/presentation/screens/create_event_review_screen.dart';
import '../../features/events/presentation/screens/create_event_tickets_screen.dart';
import '../../features/events/presentation/screens/events_screen.dart';
import '../../features/events/presentation/screens/my_events_screen.dart';
import '../../features/events/presentation/screens/ticket_type_form_screen.dart';
import '../../features/profile/data/profile_mock.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/scan/data/scan_mock.dart';
import '../../features/scan/presentation/screens/paid_tickets_screen.dart';
import '../../features/scan/presentation/screens/scan_screen.dart';
import '../../features/scan/presentation/screens/scanned_tickets_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../shared/widgets/app_messages.dart';
import '../../shared/widgets/app_tab_shell.dart';
import '../../shared/widgets/not_found_screen.dart';

/// Chemins de toutes les routes de l'app.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String verifyCode = '/signup/verify';
  static const String createPassword = '/signup/password';
  static const String home = '/';
  static const String myEvents = '/events';
  static const String createEvent = '/events/new';
  static const String createEventTickets = '/events/new/tickets';
  static const String createEventTicketType = '/events/new/tickets/type';
  static const String createEventPayment = '/events/new/payment';
  static const String createEventReview = '/events/new/review';

  // Onglets du contrôle
  static const String scan = '/scan';
  static const String paidTickets = '/paid-tickets';
  static const String scanned = '/scanned';
  static const String profile = '/profile';
}

/// Routeur unique de l'app.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) =>
          SplashScreen(onFinished: () => context.go(AppRoutes.login)),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => LoginScreen(
        onLoggedIn: () => context.go(AppRoutes.home),
        onCreateAccount: () => context.push(AppRoutes.signup),
      ),
    ),
    GoRoute(
      path: AppRoutes.signup,
      builder: (context, state) => SignupScreen(
        onCodeRequested: (phone) =>
            context.push(AppRoutes.verifyCode, extra: phone),
        // Retour à la connexion d'où l'on vient, sans empiler un second écran
        onGoToLogin: () =>
            context.canPop() ? context.pop() : context.go(AppRoutes.login),
      ),
    ),
    GoRoute(
      path: AppRoutes.verifyCode,
      // Sans numéro (page rechargée), on repart de la saisie du numéro
      redirect: (context, state) =>
          state.extra is String ? null : AppRoutes.signup,
      builder: (context, state) => OtpScreen(
        phone: state.extra! as String,
        // Remplace l'écran du code : « retour » ramène au numéro, pas à un code déjà validé
        onVerified: () => context.pushReplacement(
          AppRoutes.createPassword,
          extra: state.extra,
        ),
        onEditPhone: () => context.pop(),
      ),
    ),
    GoRoute(
      path: AppRoutes.createPassword,
      // Sans numéro vérifié (page rechargée), on repart de la saisie du numéro
      redirect: (context, state) =>
          state.extra is String ? null : AppRoutes.signup,
      builder: (context, state) => CreatePasswordScreen(
        phone: state.extra! as String,
        // go : une fois le compte créé, on ne revient plus sur l'inscription
        onAccountCreated: () => context.go(AppRoutes.home),
      ),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => EventsScreen(
        // shortcut: événements fictifs, à remplacer par ceux de l'équipe via l'API ;
        // une liste vide affiche « Vos événements »
        events: linkedEventsMock,
        onOpenScan: (event) {
          activeEventMock.value = event;
          scanSessionMock.resume();
          // push : « retour » ramène au choix de l'événement
          context.push(AppRoutes.scan);
        },
        onAddEvent: () => context.push(AppRoutes.myEvents),
        onCreateEvent: () => _startNewEvent(context),
      ),
    ),
    GoRoute(
      path: AppRoutes.myEvents,
      builder: (context, state) =>
          MyEventsScreen(onCreateEvent: () => _startNewEvent(context)),
    ),
    GoRoute(
      path: AppRoutes.createEvent,
      builder: (context, state) => CreateEventInfoScreen(
        draft: newEventDraftMock,
        onBack: () => context.pop(),
        // shortcut: pas encore de sélecteur d'image, à brancher (image_picker) si validé
        onEditPhoto: () => showComingSoon(context),
        onContinue: () => context.push(AppRoutes.createEventTickets),
      ),
    ),
    GoRoute(
      path: AppRoutes.createEventTickets,
      // Se redessine quand un type est ajouté ou modifié
      builder: (context, state) => ListenableBuilder(
        listenable: newEventDraftMock,
        builder: (context, _) => CreateEventTicketsScreen(
          capacity: newEventDraftMock.capacity,
          ticketTypes: newEventDraftMock.ticketTypes,
          onBack: () => context.pop(),
          onEditTicketType: (type) =>
              context.push(AppRoutes.createEventTicketType, extra: type),
          onAddTicketType: () => context.push(AppRoutes.createEventTicketType),
          onContinue: () => context.push(AppRoutes.createEventPayment),
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.createEventPayment,
      builder: (context, state) => CreateEventPaymentScreen(
        draft: newEventDraftMock,
        onBack: () => context.pop(),
        onContinue: () => context.push(AppRoutes.createEventReview),
      ),
    ),
    GoRoute(
      path: AppRoutes.createEventReview,
      builder: (context, state) => CreateEventReviewScreen(
        draft: newEventDraftMock,
        onBack: () => context.pop(),
        // L'étape Paiement est juste en dessous dans la pile
        onEditPayments: () => context.pop(),
        onCreate: () => _openCreatedEvent(context),
      ),
    ),
    GoRoute(
      path: AppRoutes.createEventTicketType,
      builder: (context, state) {
        // extra : le type à modifier ; absent pour un ajout
        final initial = state.extra is TicketType
            ? state.extra! as TicketType
            : null;
        return TicketTypeFormScreen(
          initial: initial,
          capacity: newEventDraftMock.capacity,
          assignedByOthers: newEventDraftMock.ticketTypes
              .where((type) => !identical(type, initial))
              .fold(0, (sum, type) => sum + type.quota),
          onBack: () => context.pop(),
          onSave: (type) {
            newEventDraftMock.saveTicketType(initial, type);
            context.pop();
          },
        );
      },
    ),
    // Onglets : chacun garde son état (et sa caméra) quand on passe à un autre
    StatefulShellRoute.indexedStack(
      // Pas d'événement actif (page rechargée) : retour au choix de l'événement
      redirect: (context, state) =>
          activeEventMock.value == null ? AppRoutes.home : null,
      builder: (context, state, navigationShell) => AppTabShell(
        currentIndex: navigationShell.currentIndex,
        onTabSelected: (index) => navigationShell.goBranch(
          index,
          // Toucher l'onglet déjà ouvert le ramène à sa page de départ
          initialLocation: index == navigationShell.currentIndex,
        ),
        child: navigationShell,
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.scan,
              builder: (context, state) => ListenableBuilder(
                listenable: scanSessionMock,
                builder: (context, _) {
                  final event = activeEventMock.value!;
                  return ScanScreen(
                    event: event,
                    entries: scanSessionMock.entries(event),
                    result: scanSessionMock.current,
                    onChangeEvent: () => _changeEvent(context),
                    onCodeScanned: (code) => scanSessionMock.scan(event, code),
                    onResume: scanSessionMock.resume,
                  );
                },
              ),
            ),
          ],
        ),
        // Les deux listes suivent la session : un billet scanné y apparaît aussitôt
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.paidTickets,
              builder: (context, state) => ListenableBuilder(
                listenable: scanSessionMock,
                builder: (context, _) {
                  final event = activeEventMock.value!;
                  return PaidTicketsScreen(
                    event: event,
                    tickets: scanSessionMock.tickets(event),
                    entries: scanSessionMock.entries(event),
                    onChangeEvent: () => _changeEvent(context),
                  );
                },
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.scanned,
              builder: (context, state) => ListenableBuilder(
                listenable: scanSessionMock,
                builder: (context, _) {
                  final event = activeEventMock.value!;
                  return ScannedTicketsScreen(
                    event: event,
                    scannedTickets: scanSessionMock.scannedTickets(event),
                    typeNames: {
                      for (final t in scanSessionMock.tickets(event))
                        t.type.name,
                    }.toList(),
                    entries: scanSessionMock.entries(event),
                    gate: scanSessionMock.gate,
                    onChangeEvent: () => _changeEvent(context),
                  );
                },
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) => ProfileScreen(
                teamName: profileTeamNameMock,
                email: profileEmailMock,
                // shortcut: les pages du profil n'ont pas encore de design, à brancher une à une
                onOpenItem: (_) => showComingSoon(context),
                onLogout: () {
                  // shortcut: pas de session réelle à fermer, à brancher sur l'API.
                  // L'événement actif reste en mémoire : les onglets encore à l'écran
                  // pendant la transition le lisent, et le prochain choix le remplace
                  scanSessionMock.resume();
                  // go : après la déconnexion, « retour » ne ramène pas dans l'app
                  context.go(AppRoutes.login);
                },
              ),
            ),
          ],
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) =>
      NotFoundScreen(onBackHome: () => context.go(AppRoutes.home)),
);

/// Ouvre la création d'événement avec un brouillon vierge.
void _startNewEvent(BuildContext context) {
  newEventDraftMock.reset();
  context.push(AppRoutes.createEvent);
}

/// Quitte le contrôle pour choisir un autre événement.
void _changeEvent(BuildContext context) {
  // Le verdict affiché concerne l'événement qu'on quitte
  scanSessionMock.resume();
  context.canPop() ? context.pop() : context.go(AppRoutes.home);
}

/// Crée l'événement du brouillon, le rend actif et ouvre le Scan sur « Entrée autorisée ».
void _openCreatedEvent(BuildContext context) {
  final now = DateTime.now();
  // shortcut: création et premier billet simulés (1 billet vendu puis scanné), à remplacer
  // par la création via l'API puis l'ouverture du Scan sans verdict
  final event = newEventDraftMock.toEvent(
    id: 'new-${now.microsecondsSinceEpoch}',
    image: AppAssets.eventElectro,
    fallbackTitle: AppStrings.newEventTitle,
    today: now,
    paidCount: 1,
  );
  linkedEventsMock.insert(0, event);
  activeEventMock.value = event;
  final ticket = scanSessionMock.addTicket(
    event,
    type: newEventDraftMock.ticketTypes.firstOrNull,
  );
  scanSessionMock.scan(event, ticket.number, now: now);
  // go : la création est terminée, « retour » ne doit plus y ramener
  context.go(AppRoutes.scan);
}
