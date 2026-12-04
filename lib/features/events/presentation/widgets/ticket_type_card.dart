import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/count_formatter.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/widgets/gradient_icon_badge.dart';
import '../../data/models/ticket_type.dart';

/// Carte d'un type de ticket : nom, prix et quota, avec un bouton pour le modifier.
class TicketTypeCard extends StatelessWidget {
  const TicketTypeCard({
    super.key,
    required this.ticketType,
    required this.onEdit,
  });

  final TicketType ticketType;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(ticketType.name, style: AppTextStyles.title),
              ),
              IconButton(
                tooltip: AppStrings.editTicketType,
                onPressed: onEdit,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: const GradientIconBadge(icon: Icons.edit_rounded),
              ),
            ],
          ),
          const Divider(height: AppDimens.spaceL),
          Row(
            children: [
              Expanded(
                child: Text(
                  formatPrice(ticketType.price),
                  style: AppTextStyles.bodyStrong,
                ),
              ),
              Text(
                formatCount(
                  ticketType.quota,
                  AppStrings.ticketOne,
                  AppStrings.ticketMany,
                ),
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
