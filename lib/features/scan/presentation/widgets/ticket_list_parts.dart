import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/gradient_icon_badge.dart';
import '../../data/models/paid_ticket.dart';

/// Titre d'un onglet de liste, son total en pastille et un sous-titre.
class TicketListTitle extends StatelessWidget {
  const TicketListTitle({
    super.key,
    required this.title,
    required this.count,
    required this.subtitle,
  });

  final String title;
  final int count;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: AppTextStyles.headline)),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.chipPaddingH,
                vertical: AppDimens.chipPaddingV,
              ),
              decoration: BoxDecoration(
                color: AppColors.primarySurface,
                borderRadius: BorderRadius.circular(AppDimens.radiusPill),
              ),
              child: Text(
                '$count',
                style: AppTextStyles.captionStrong.copyWith(
                  color: AppColors.primaryDark,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimens.spaceXs),
        Text(
          subtitle,
          style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

/// Recherche par nom ou référence de billet.
class TicketSearchField extends StatelessWidget {
  const TicketSearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: AppTextStyles.input,
      decoration: const InputDecoration(
        hintText: AppStrings.ticketSearchHint,
        prefixIcon: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimens.spaceM),
          child: GradientIconBadge(
            icon: Icons.search_rounded,
            colors: [AppColors.info, AppColors.info],
          ),
        ),
        prefixIconConstraints: BoxConstraints(),
      ),
    );
  }
}

/// Bloc gris qui regroupe des lignes de billets séparées par un trait.
class TicketListCard extends StatelessWidget {
  const TicketListCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceM),
              child: children[i],
            ),
          ],
        ],
      ),
    );
  }
}

/// « Awa Ndiaye », ou « Titulaire inconnu » pour un billet sans nom.
String holderName(PaidTicket ticket) =>
    ticket.holder.isEmpty ? AppStrings.unknownHolder : ticket.holder;

/// « NE-2406-00842 · Standard ».
String ticketReference(PaidTicket ticket) =>
    '${ticket.number}${AppStrings.dot}${ticket.type.name}';

/// Garde les billets dont le nom ou la référence contient [query].
List<PaidTicket> searchTickets(List<PaidTicket> tickets, String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return tickets;
  return tickets
      .where(
        (t) =>
            t.holder.toLowerCase().contains(q) ||
            t.number.toLowerCase().contains(q),
      )
      .toList();
}
