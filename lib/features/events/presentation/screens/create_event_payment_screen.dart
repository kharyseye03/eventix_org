import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/info_note.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../data/models/new_event_draft.dart';
import '../../data/models/payment_channel.dart';
import '../widgets/create_event_layout.dart';
import '../widgets/payment_channel_card.dart';

/// Création d'un événement, étape 3 : les canaux de paiement et leurs numéros.
class CreateEventPaymentScreen extends StatelessWidget {
  const CreateEventPaymentScreen({
    super.key,
    required this.draft,
    required this.onBack,
    required this.onContinue,
  });

  final NewEventDraft draft;
  final VoidCallback onBack;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: draft,
      builder: (context, _) => CreateEventLayout(
        stepIndex: 2,
        onBack: onBack,
        content: [
          const Text(AppStrings.paymentTitle, style: AppTextStyles.eventTitle),
          const SizedBox(height: AppDimens.spaceS),
          const Text(AppStrings.paymentSubtitle, style: AppTextStyles.body),
          const SizedBox(height: AppDimens.spaceL),
          for (final channel in PaymentChannel.values) ...[
            PaymentChannelCard(
              // La clé garde chaque champ attaché à son canal quand un autre s'ouvre
              key: ValueKey(channel),
              label: channel.label,
              enabled: draft.payments.containsKey(channel),
              initialNumber: draft.payments[channel] ?? '',
              onToggle: () => draft.togglePayment(channel),
              onNumberChanged: (digits) =>
                  draft.setPaymentNumber(channel, digits),
            ),
            const SizedBox(height: AppDimens.spaceM),
          ],
          const InfoNote(
            icon: Icons.verified_user_rounded,
            title: AppStrings.paymentNoteTitle,
            message: AppStrings.paymentNoteMessage,
            background: AppColors.surface,
          ),
        ],
        // shortcut: aucun canal ni numéro n'est exigé pendant la phase maquette,
        // à valider (au moins un canal, numéros valides) avant le build de l'APK
        bottom: PrimaryButton(
          label: AppStrings.reviewEvent,
          onPressed: onContinue,
        ),
      ),
    );
  }
}
