import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Squelette des écrans à onglets : le contenu, puis la barre du bas.
class AppTabShell extends StatelessWidget {
  const AppTabShell({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    required this.child,
  });

  // Une seule famille d'icônes pour la barre : toutes pleines et arrondies
  static const IconData scanIcon = Icons.qr_code_rounded;
  static const IconData paidTicketsIcon = Icons.confirmation_number_rounded;
  static const IconData scannedIcon = Icons.watch_later_rounded;
  static const IconData profileIcon = Icons.person_rounded;

  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      // Trait sur toute la largeur pour détacher la barre du contenu
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: AppDimens.borderWidth),
          NavigationBar(
            selectedIndex: currentIndex,
            onDestinationSelected: onTabSelected,
            destinations: const [
              NavigationDestination(
                icon: Icon(scanIcon),
                label: AppStrings.tabScan,
              ),
              NavigationDestination(
                icon: Icon(paidTicketsIcon),
                label: AppStrings.tabPaidTickets,
              ),
              NavigationDestination(
                icon: Icon(scannedIcon),
                label: AppStrings.tabScanned,
              ),
              NavigationDestination(
                icon: Icon(profileIcon),
                label: AppStrings.tabProfile,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
