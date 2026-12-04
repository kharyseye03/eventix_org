/// Une catégorie de billet d'un événement (Standard, Premium…).
class TicketType {
  const TicketType({
    required this.name,
    required this.price,
    required this.quota,
  });

  final String name;

  /// Prix unitaire en francs CFA.
  final int price;

  /// Nombre de billets mis en vente.
  final int quota;
}
