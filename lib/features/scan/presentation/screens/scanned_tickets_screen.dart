import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/count_formatter.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/widgets/filter_pills.dart';
import '../../../events/data/models/event.dart';
import '../../data/models/paid_ticket.dart';
import '../widgets/active_event_header.dart';
import '../widgets/ticket_list_parts.dart';

/// Onglet « Déjà scannés » : entrées autorisées, la plus récente en premier.
class ScannedTicketsScreen extends StatefulWidget {
  const ScannedTicketsScreen({
    super.key,
    required this.event,
    required this.scannedTickets,
    required this.typeNames,
    required this.entries,
    required this.gate,
    required this.onChangeEvent,
  });

  final Event event;

  /// Billets scannés, déjà triés du plus récent au plus ancien.
  final List<PaidTicket> scannedTickets;

  /// Types de billets de l'événement, un filtre chacun.
  final List<String> typeNames;

  /// Entrées validées, y compris celles de la session en cours.
  final int entries;
  final String gate;
  final VoidCallback onChangeEvent;

  @override
  State<ScannedTicketsScreen> createState() => _ScannedTicketsScreenState();
}

class _ScannedTicketsScreenState extends State<ScannedTicketsScreen> {
  String _query = '';
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    final total = widget.event.paidCount;
    final entries = widget.entries;
    final progress = total == 0 ? 0.0 : (entries / total).clamp(0.0, 1.0);
    final types = widget.typeNames;
    final filter = _filter > types.length ? 0 : _filter;
    final shown = searchTickets(
      widget.scannedTickets,
      _query,
    ).where((t) => filter == 0 || t.type.name == types[filter - 1]).toList();
    final entriesLabel = formatCount(
      entries,
      AppStrings.entryOneSuffix,
      AppStrings.entriesSuffix,
    );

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
            title: AppStrings.tabScanned,
            count: entries,
            subtitle: AppStrings.scannedSubtitle,
          ),
          const SizedBox(height: AppDimens.spaceM),
          Container(
            padding: const EdgeInsets.all(AppDimens.spaceM),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppDimens.radiusL),
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('$entries', style: AppTextStyles.eventTitle),
                    const SizedBox(width: AppDimens.spaceS),
                    Expanded(
                      child: Text(
                        '/ $total ${AppStrings.entriesSuffix}',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    Text(
                      '${(progress * 100).round()}${AppStrings.percent}',
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimens.spaceS),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: AppDimens.progressHeight,
                  color: AppColors.primary,
                  backgroundColor: AppColors.background,
                  borderRadius: BorderRadius.circular(AppDimens.radiusPill),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.spaceM),
          TicketSearchField(onChanged: (q) => setState(() => _query = q)),
          const SizedBox(height: AppDimens.spaceM),
          FilterPills(
            labels: [AppStrings.all, ...types],
            selectedIndex: filter,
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
              children: [
                for (final t in shown)
                  _ScannedTicketRow(ticket: t, gate: widget.gate),
              ],
            ),
          const SizedBox(height: AppDimens.spaceM),
          Text(
            '$entriesLabel${AppStrings.dot}${AppStrings.duplicatesExcluded}',
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ScannedTicketRow extends StatelessWidget {
  const _ScannedTicketRow({required this.ticket, required this.gate});

  final PaidTicket ticket;

  // shortcut: une seule porte pour toute la session, à recevoir par billet de l'API
  final String gate;

  @override
  Widget build(BuildContext context) {
    final secondary = AppTextStyles.caption.copyWith(
      color: AppColors.textSecondary,
    );

    return Row(
      children: [
        const Icon(
          Icons.check_box_rounded,
          size: AppDimens.iconSize,
          color: AppColors.success,
        ),
        const SizedBox(width: AppDimens.spaceM),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(holderName(ticket), style: AppTextStyles.bodyStrong),
              const SizedBox(height: AppDimens.spaceXs),
              Text(ticketReference(ticket), style: secondary),
            ],
          ),
        ),
        const SizedBox(width: AppDimens.spaceS),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(formatTime(ticket.scannedAt!), style: AppTextStyles.cardTitle),
            const SizedBox(height: AppDimens.spaceXs),
            Text(gate, style: secondary),
          ],
        ),
      ],
    );
  }
}
