import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/widgets/filter_pills.dart';
import '../../../events/data/models/event.dart';
import '../../data/models/paid_ticket.dart';
import '../widgets/active_event_header.dart';
import '../widgets/ticket_list_parts.dart';

/// Onglet « Billets payés » : ventes de l'événement actif et état de chaque billet.
class PaidTicketsScreen extends StatefulWidget {
  const PaidTicketsScreen({
    super.key,
    required this.event,
    required this.tickets,
    required this.entries,
    required this.onChangeEvent,
    this.now,
  });

  final Event event;

  /// Billets à lister (la liste peut être partielle : le total vient de [event]).
  final List<PaidTicket> tickets;

  /// Entrées validées, y compris celles de la session en cours.
  final int entries;
  final VoidCallback onChangeEvent;

  /// Heure de la dernière mise à jour (tests) ; par défaut, maintenant.
  final DateTime? now;

  @override
  State<PaidTicketsScreen> createState() => _PaidTicketsScreenState();
}

class _PaidTicketsScreenState extends State<PaidTicketsScreen> {
  String _query = '';
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    final paid = widget.event.paidCount;
    final entries = widget.entries;
    final toScan = (paid - entries).clamp(0, paid);
    final shown = searchTickets(widget.tickets, _query).where((t) {
      return switch (_filter) {
        1 => t.scannedAt == null,
        2 => t.scannedAt != null,
        _ => true,
      };
    }).toList();
    final shownLabel = shown.length <= 1
        ? AppStrings.ticketsShownOne
        : AppStrings.ticketsShownMany;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppDimens.screenPadding),
        children: [
          ActiveEventHeader(
            event: widget.event,
            onChangeEvent: widget.onChangeEvent,
          ),
          const SizedBox(height: AppDimens.spaceL),
          TicketListTitle(
            title: AppStrings.tabPaidTickets,
            count: paid,
            subtitle: AppStrings.paidTicketsSubtitle,
          ),
          const SizedBox(height: AppDimens.spaceM),
          _StatsCard(paid: paid, entries: entries, toScan: toScan),
          const SizedBox(height: AppDimens.spaceM),
          TicketSearchField(onChanged: (q) => setState(() => _query = q)),
          const SizedBox(height: AppDimens.spaceM),
          FilterPills(
            labels: [
              '${AppStrings.all} ($paid)',
              '${AppStrings.toScan} ($toScan)',
              '${AppStrings.scanned} ($entries)',
            ],
            selectedIndex: _filter,
            onChanged: (i) => setState(() => _filter = i),
          ),
          const SizedBox(height: AppDimens.spaceM),
          if (shown.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: AppDimens.spaceL),
              child: Text(
                AppStrings.noTicketFound,
                style: AppTextStyles.body,
                textAlign: TextAlign.center,
              ),
            )
          else
            TicketListCard(
              children: [for (final t in shown) _PaidTicketRow(ticket: t)],
            ),
          const SizedBox(height: AppDimens.spaceM),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${shown.length} $shownLabel$paid',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              // shortcut: heure d'affichage, à remplacer par l'heure de la dernière
              // synchronisation avec l'API
              Text(
                '${AppStrings.upToDate}${formatTime(widget.now ?? DateTime.now())}',
                style: AppTextStyles.captionStrong.copyWith(
                  color: AppColors.primaryDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Vendus, déjà scannés et à scanner, côte à côte.
class _StatsCard extends StatelessWidget {
  const _StatsCard({
    required this.paid,
    required this.entries,
    required this.toScan,
  });

  final int paid;
  final int entries;
  final int toScan;

  @override
  Widget build(BuildContext context) {
    Widget stat(int value, String label, {Color? color}) => Expanded(
      child: Column(
        children: [
          Text(
            '$value',
            style: AppTextStyles.eventTitle.copyWith(color: color),
          ),
          const SizedBox(height: AppDimens.spaceXs),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );

    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            stat(paid, AppStrings.sold, color: AppColors.primaryDark),
            const VerticalDivider(width: AppDimens.spaceM),
            stat(entries, AppStrings.alreadyScannedStat),
            const VerticalDivider(width: AppDimens.spaceM),
            stat(toScan, AppStrings.toScan),
          ],
        ),
      ),
    );
  }
}

class _PaidTicketRow extends StatelessWidget {
  const _PaidTicketRow({required this.ticket});

  final PaidTicket ticket;

  @override
  Widget build(BuildContext context) {
    final scannedAt = ticket.scannedAt;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(holderName(ticket), style: AppTextStyles.bodyStrong),
            ),
            Text(
              formatPrice(ticket.type.price),
              style: AppTextStyles.bodyStrong,
            ),
          ],
        ),
        const SizedBox(height: AppDimens.spaceXs),
        Row(
          children: [
            Expanded(
              child: Text(
                ticketReference(ticket),
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.chipPaddingH,
                vertical: AppDimens.chipPaddingV,
              ),
              decoration: BoxDecoration(
                color: scannedAt == null
                    ? AppColors.primarySurface
                    : AppColors.border,
                borderRadius: BorderRadius.circular(AppDimens.radiusPill),
              ),
              child: Text(
                scannedAt == null
                    ? AppStrings.toScan
                    : '${AppStrings.scannedAt}${formatTime(scannedAt)}',
                style: AppTextStyles.captionStrong.copyWith(
                  color: scannedAt == null
                      ? AppColors.primaryDark
                      : AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
