# Eventix Org

**Eventix Org** est l'application mobile des organisateurs Eventix : créer ses événements, définir ses billets et ses canaux de paiement **Mobile Money**, puis contrôler les entrées le jour J en scannant les QR codes des participants.

C'est le pendant professionnel de l'app client [Eventix](https://github.com/), où le public découvre les événements et achète ses billets.

> Projet en cours de développement : l'interface est construite écran par écran à partir d'une maquette Figma, sur des données fictives en attendant l'API.

## Fonctionnalités prévues

- **Compte organisateur** : connexion par numéro de téléphone et mot de passe, inscription avec vérification du numéro par SMS.
- **Mes événements** : liste des événements de l'équipe (en cours, à venir, passés) et choix de l'événement à contrôler.
- **Création d'événement** en quatre étapes :
  - **Infos** : photo, libellé, date, heure, lieu et nombre total de places ;
  - **Billets** : types de tickets (Standard, Premium, VIP…) avec prix et quota, dans la limite de la capacité ;
  - **Paiements** : Wave, Orange Money, Free Money, avec un numéro de réception par canal ;
  - **Vérification** : récapitulatif avant publication.
- **Contrôle des entrées** : scan des QR codes, compteur d'entrées en temps réel.
- **Billets vendus** et **billets déjà scannés** pour l'événement actif.
- **Profil** : informations du compte et réglages.

## Stack technique

- [Flutter](https://flutter.dev) / Dart
- [go_router](https://pub.dev/packages/go_router) pour la navigation
- Police Outfit, icônes Material (version arrondie)

## Architecture

Le code suit une organisation **par fonctionnalité** (feature-based) :

```
lib/
├── main.dart
├── core/          → les fondations, rien de visible
│   ├── constants/ → couleurs, typographie, dimensions, textes, assets, durées
│   ├── theme/     → thème global de l'app
│   └── router/    → toutes les routes (go_router)
├── shared/        → widgets et formatters réutilisés partout
└── features/      → un dossier par fonctionnalité
    └── <feature>/
        ├── data/          → modèles et données fictives
        └── presentation/  → écrans et widgets propres à la feature
```

En résumé : `core/` dit comment l'app doit être, `shared/` fournit les briques, `features/` construit les écrans avec.

### Conventions

- Aucune valeur en dur dans les écrans : on passe toujours par `AppColors`, `AppDimens`, `AppStrings`, `AppAssets`…
- Navigation uniquement via `go_router`, avec les chemins déclarés dans `AppRoutes`.
- `shared/` ne dépend d'aucune feature : un widget partagé reçoit ses données en paramètres.
- Les raccourcis temporaires sont signalés par un commentaire `// shortcut: <la limite>, <quand le remplacer>`.
- Les animations restent discrètes et respectent le réglage « réduire les animations » du téléphone.

## Démarrer

Prérequis : Flutter (canal stable) installé.

```bash
flutter pub get
flutter run
```

Vérifications avant chaque contribution :

```bash
flutter analyze
flutter test
```

## Workflow Git

- `main` : version stable
- `develop` : intégration
- `feature/<nom>` : une branche par fonctionnalité, créée depuis `develop`

## Avancement

- [ ] Fondations (thème, constantes, routeur)
- [ ] Connexion
- [ ] Inscription et vérification SMS
- [ ] Mes événements et choix de l'événement
- [ ] Création d'événement (infos, billets, paiements, vérification)
- [ ] Scan des entrées
- [ ] Billets vendus et déjà scannés
- [ ] Profil
