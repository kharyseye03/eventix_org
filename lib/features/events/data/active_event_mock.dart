import 'package:flutter/foundation.dart';

import 'models/event.dart';

// shortcut: événement actif gardé en mémoire (perdu au redémarrage), à remplacer par
// la session de contrôle renvoyée par l'API quand elle sera prête
final ValueNotifier<Event?> activeEventMock = ValueNotifier<Event?>(null);
