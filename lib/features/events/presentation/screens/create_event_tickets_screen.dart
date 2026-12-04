import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/gradient_icon_badge.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../data/models/ticket_type.dart';
import '../widgets/capacity_card.dart';
import '../widgets/create_event_layout.dart';
import '../widgets/ticket_type_card.dart';

/// Création d'un événement, étape 2 : les types de tickets (prix et quota).
class CreateEventTicketsScreen extends StatelessWidget {
  const CreateEventTicketsScreen({
    super.key,
    required this.capacity,
    required this.ticketTypes,
    required this.onBack,
    required this.onEditTicketType,
    required this.onAddTicketType,
    required this.onContinue,
  });

  final int capacity;
  final List<TicketType> ticketTypes;
  final VoidCallback onBack;
  final ValueChanged<TicketType> onEditTicketType;
  final VoidCallback onAddTicketType;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final assigned = ticketTypes.fold(0, (sum, type) => sum + type.quota);

    return CreateEventLayout(
      stepIndex: 1,
      onBack: onBack,
      content: [
        const Text(
          AppStrings.ticketTypesTitle,
          style: AppTextStyles.eventTitle,
        ),
        const SizedBox(height: AppDimens.spaceS),
        const Text(AppStrings.ticketTypesSubtitle, style: AppTextStyles.body),
        const SizedBox(height: AppDimens.spaceL),
        CapacityCard(capacity: capacity, assigned: assigned),
        for (final type in ticketTypes) ...[
          const SizedBox(height: AppDimens.spaceM),
          TicketTypeCard(
            ticketType: type,
            onEdit: () => onEditTicketType(type),
          ),
        ],
        const SizedBox(height: AppDimens.spaceM),
        OutlinedButton(
          onPressed: onAddTicketType,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: AppDimens.spaceM),
          ),
          child: const Row(
            children: [
              GradientIconBadge(icon: Icons.add_rounded),
              SizedBox(width: AppDimens.spaceM),
              Flexible(child: Text(AppStrings.addTicketType)),
            ],
          ),
        ),
        const SizedBox(height: AppDimens.spaceM),
        Text(
          AppStrings.quotaNote.replaceAll('{places}', '$capacity'),
          style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
        ),
      ],
      // Au moins un type, et pas plus de tickets que de places
      bottom: PrimaryButton(
        label: AppStrings.configurePayments,
        onPressed: ticketTypes.isNotEmpty && assigned <= capacity
            ? onContinue
            : null,
      ),
    );
  }
}
