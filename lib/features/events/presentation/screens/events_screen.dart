import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/count_formatter.dart';
import '../../../../shared/widgets/app_logo.dart';
import '../../../../shared/widgets/page_header.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/segmented_tabs.dart';
import '../../data/models/event.dart';
import '../widgets/linked_event_card.dart';
import 'my_events_screen.dart';

/// « Quel événement contrôlez-vous ? » : choix de l'événement à contrôler.
class EventsScreen extends StatefulWidget {
  const EventsScreen({
    super.key,
    required this.events,
    required this.onOpenScan,
    required this.onAddEvent,
    required this.onCreateEvent,
  });

  final List<Event> events;
  final ValueChanged<Event> onOpenScan;

  /// Bouton noir « Ajouter un événement » de la liste.
  final VoidCallback onAddEvent;

  /// Bouton de « Vos événements », quand la liste est vide.
  final VoidCallback onCreateEvent;

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

/// Onglets de filtre, dans l'ordre de la maquette ; null = tous.
const List<(String, EventStatus?)> _filters = [
  (AppStrings.filterAll, null),
  (AppStrings.filterUpcoming, EventStatus.upcoming),
  (AppStrings.filterOngoing, EventStatus.ongoing),
  (AppStrings.filterPast, EventStatus.past),
];

class _EventsScreenState extends State<EventsScreen> {
  int _filterIndex = 0;

  // Par défaut, l'événement en cours : c'est le plus probable à contrôler
  late String? _selectedId =
      (widget.events
                  .where((e) => e.status == EventStatus.ongoing)
                  .firstOrNull ??
              widget.events.firstOrNull)
          ?.id;

  Event? get _selected =>
      widget.events.where((e) => e.id == _selectedId).firstOrNull;

  List<Event> _eventsWith(EventStatus? status) => status == null
      ? widget.events
      : widget.events.where((e) => e.status == status).toList();

  @override
  Widget build(BuildContext context) {
    // Aucun événement lié : on montre directement « Vos événements »
    if (widget.events.isEmpty) {
      return MyEventsScreen(onCreateEvent: widget.onCreateEvent);
    }
    return Scaffold(body: SafeArea(child: _buildList()));
  }

  Widget _buildList() {
    final visible = _eventsWith(_filters[_filterIndex].$2);
    final count = widget.events.length;
    final selected = _selected;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppDimens.screenPadding,
              AppDimens.screenPadding,
              AppDimens.screenPadding,
              AppDimens.spaceM,
            ),
            children: [
              const _Logo(),
              const SizedBox(height: AppDimens.spaceXl),
              const PageHeader(
                title: AppStrings.eventsTitle,
                subtitle: AppStrings.eventsSubtitle,
              ),
              const SizedBox(height: AppDimens.spaceL),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      AppStrings.linkedEventsOverline,
                      style: AppTextStyles.overline.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  Text(
                    count.toString().padLeft(2, '0'),
                    style: AppTextStyles.overline,
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.spaceM),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      AppStrings.linkedEventsTitle,
                      style: AppTextStyles.title,
                    ),
                  ),
                  Text(
                    formatCount(
                      count,
                      AppStrings.eventOne,
                      AppStrings.eventMany,
                    ),
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.spaceM),
              SegmentedTabs(
                labels: [
                  for (final (label, status) in _filters)
                    '$label${AppStrings.dot}${_eventsWith(status).length}',
                ],
                selectedIndex: _filterIndex,
                onChanged: (index) => setState(() => _filterIndex = index),
              ),
              const SizedBox(height: AppDimens.spaceM),
              if (visible.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppDimens.spaceXl),
                  child: Text(
                    AppStrings.noEventInFilter,
                    style: AppTextStyles.body,
                    textAlign: TextAlign.center,
                  ),
                ),
              for (final event in visible) ...[
                LinkedEventCard(
                  event: event,
                  selected: event.id == _selectedId,
                  onTap: () => setState(() => _selectedId = event.id),
                ),
                const SizedBox(height: AppDimens.spaceM),
              ],
            ],
          ),
        ),
        // Actions toujours visibles en bas, la liste défile au-dessus
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppDimens.screenPadding,
            0,
            AppDimens.screenPadding,
            AppDimens.screenPadding,
          ),
          child: Column(
            children: [
              PrimaryButton(
                label: AppStrings.openScan,
                onPressed: selected == null
                    ? null
                    : () => widget.onOpenScan(selected),
              ),
              const SizedBox(height: AppDimens.spaceM),
              PrimaryButton(
                label: AppStrings.addEvent,
                icon: Icons.add_rounded,
                dark: true,
                onPressed: widget.onAddEvent,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: Alignment.centerLeft,
      child: AppLogo(height: AppDimens.logoHeightLarge),
    );
  }
}
