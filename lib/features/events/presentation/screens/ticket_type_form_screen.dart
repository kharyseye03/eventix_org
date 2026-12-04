import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/count_formatter.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/widgets/labeled_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../data/models/ticket_type.dart';
import '../widgets/create_event_layout.dart';

/// Ajout ou modification d'un type de ticket : libellé, prix et nombre de tickets.
class TicketTypeFormScreen extends StatefulWidget {
  const TicketTypeFormScreen({
    super.key,
    required this.capacity,
    required this.assignedByOthers,
    required this.onBack,
    required this.onSave,
    this.initial,
  });

  final int capacity;

  /// Places déjà prises par les autres types de tickets.
  final int assignedByOthers;
  final VoidCallback onBack;
  final ValueChanged<TicketType> onSave;

  /// Type à modifier ; null pour un nouveau type.
  final TicketType? initial;

  @override
  State<TicketTypeFormScreen> createState() => _TicketTypeFormScreenState();
}

class _TicketTypeFormScreenState extends State<TicketTypeFormScreen> {
  late final _name = TextEditingController(text: widget.initial?.name);
  late final _price = TextEditingController(
    text: widget.initial == null ? null : groupThousands(widget.initial!.price),
  );
  late final _quota = TextEditingController(
    text: widget.initial?.quota.toString(),
  );

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _quota.dispose();
    super.dispose();
  }

  /// Libellé, prix et nombre remplis, sans dépasser les places disponibles.
  bool _canSave(int available) {
    final quota = parseGroupedInt(_quota.text);
    return _name.text.trim().isNotEmpty &&
        parseGroupedInt(_price.text) > 0 &&
        quota > 0 &&
        quota <= available;
  }

  void _save() {
    widget.onSave(
      TicketType(
        name: _name.text.trim(),
        price: parseGroupedInt(_price.text),
        quota: parseGroupedInt(_quota.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final available = (widget.capacity - widget.assignedByOthers).clamp(
      0,
      widget.capacity,
    );
    final assignedAfter =
        widget.assignedByOthers + parseGroupedInt(_quota.text);
    final fits = assignedAfter <= widget.capacity;
    final suffixStyle = AppTextStyles.caption.copyWith(
      color: AppColors.textSecondary,
    );

    return CreateEventLayout(
      title: AppStrings.ticketTypeScreenTitle,
      stepIndex: 1,
      onBack: widget.onBack,
      content: [
        const Text(AppStrings.ticketTypeTitle, style: AppTextStyles.eventTitle),
        const SizedBox(height: AppDimens.spaceS),
        const Text(AppStrings.ticketTypeSubtitle, style: AppTextStyles.body),
        const SizedBox(height: AppDimens.spaceL),
        LabeledField(
          label: AppStrings.ticketNameLabel,
          child: TextField(
            controller: _name,
            onChanged: (_) => setState(() {}),
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.sentences,
            style: AppTextStyles.input,
            decoration: const InputDecoration(
              hintText: AppStrings.ticketNameHint,
            ),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        LabeledField(
          label: AppStrings.ticketPriceLabel,
          child: TextField(
            controller: _price,
            onChanged: (_) => setState(() {}),
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            inputFormatters: [ThousandsInputFormatter()],
            style: AppTextStyles.inputLarge,
            decoration: InputDecoration(
              hintText: AppStrings.ticketPriceHint,
              suffixText: AppStrings.currency,
              suffixStyle: suffixStyle,
            ),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        LabeledField(
          label: AppStrings.ticketQuotaLabel,
          child: TextField(
            controller: _quota,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: AppTextStyles.inputLarge,
            // Le récapitulatif « Après cet ajout » suit la saisie
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: AppStrings.ticketQuotaHint,
              suffixText: AppStrings.ticketMany,
              suffixStyle: suffixStyle,
            ),
          ),
        ),
        const SizedBox(height: AppDimens.spaceS),
        Text(
          '${AppStrings.maxAvailable}${formatCount(available, AppStrings.ticketOne, AppStrings.ticketMany)}.\n'
          '${AppStrings.oneTicketOnePlace}',
          style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppDimens.spaceL),
        Container(
          padding: const EdgeInsets.all(AppDimens.spaceM),
          decoration: BoxDecoration(
            color: AppColors.primarySurface,
            borderRadius: BorderRadius.circular(AppDimens.radiusL),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                AppStrings.afterThisAddOverline,
                style: AppTextStyles.overline,
              ),
              const SizedBox(height: AppDimens.spaceS),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '$assignedAfter / ${widget.capacity} ${AppStrings.placesAssigned}',
                      style: AppTextStyles.bodyStrong,
                    ),
                  ),
                  // Coche verte si ça tient dans la capacité, alerte rouge sinon
                  Semantics(
                    label: fits ? null : AppStrings.overCapacity,
                    child: Icon(
                      fits ? Icons.check_box_rounded : Icons.error_rounded,
                      size: AppDimens.iconSize,
                      color: fits ? AppColors.success : AppColors.error,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
      bottom: PrimaryButton(
        label: AppStrings.saveTicketType,
        onPressed: _canSave(available) ? _save : null,
      ),
    );
  }
}
