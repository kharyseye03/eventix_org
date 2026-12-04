// shortcut: taux fixe dans l'app, à recevoir de l'API quand elle sera branchée
const int commissionPercent = 1;

/// Commission prélevée sur un ticket, arrondie au franc le plus proche.
int commissionFor(int price) => (price * commissionPercent / 100).round();
