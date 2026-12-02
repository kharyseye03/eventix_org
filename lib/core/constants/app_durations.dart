/// Durées d'animation : courtes pour rester discrètes.
///
/// Les widgets animés doivent passer à [Duration.zero] quand le téléphone
/// demande de réduire les animations (MediaQuery.disableAnimations).
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);
}
