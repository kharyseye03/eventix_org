import '../../../../core/constants/constants.dart';

/// Canal mobile money par lequel l'organisateur reçoit l'argent des billets.
enum PaymentChannel {
  wave(AppStrings.wave),
  orangeMoney(AppStrings.orangeMoney),
  freeMoney(AppStrings.freeMoney);

  const PaymentChannel(this.label);

  final String label;
}
