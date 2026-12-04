import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/widgets/gradient_icon_badge.dart';
import '../../../../shared/widgets/labeled_field.dart';
import '../../../../shared/widgets/picker_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../data/models/new_event_draft.dart';
import '../widgets/create_event_layout.dart';
import '../widgets/event_photo_field.dart';

/// Création d'un événement, étape 1 : les infos (photo, libellé, date, lieu, places).
class CreateEventInfoScreen extends StatefulWidget {
  const CreateEventInfoScreen({
    super.key,
    required this.draft,
    required this.onBack,
    required this.onEditPhoto,
    required this.onContinue,
  });

  /// Reçoit la saisie, relue à l'étape « Vérifier ».
  final NewEventDraft draft;
  final VoidCallback onBack;
  final VoidCallback onEditPhoto;
  final VoidCallback onContinue;

  @override
  State<CreateEventInfoScreen> createState() => _CreateEventInfoScreenState();
}

class _CreateEventInfoScreenState extends State<CreateEventInfoScreen> {
  NewEventDraft get _draft => widget.draft;

  late final _name = TextEditingController(text: _draft.name);
  late final _venue = TextEditingController(text: _draft.venue);
  late final _capacity = TextEditingController(text: '${_draft.capacity}');

  @override
  void dispose() {
    _name.dispose();
    _venue.dispose();
    _capacity.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _draft.date ?? today,
      firstDate: today,
      lastDate: DateTime(today.year + 3, today.month, today.day),
    );
    if (picked != null) setState(() => _draft.date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _draft.time ?? const TimeOfDay(hour: 20, minute: 0),
    );
    if (picked != null) setState(() => _draft.time = picked);
  }

  String? get _timeLabel {
    final time = _draft.time;
    return time == null ? null : formatHourMinute(time.hour, time.minute);
  }

  @override
  Widget build(BuildContext context) {
    return CreateEventLayout(
      stepIndex: 0,
      onBack: widget.onBack,
      content: [
        const Text(AppStrings.eventInfoTitle, style: AppTextStyles.eventTitle),
        const SizedBox(height: AppDimens.spaceL),
        LabeledField(
          label: AppStrings.eventPhotoLabel,
          child: EventPhotoField(
            // shortcut: photo d'exemple, à remplacer par la photo choisie
            // quand le sélecteur d'image sera branché
            image: AppAssets.eventElectro,
            onEdit: widget.onEditPhoto,
          ),
        ),
        const SizedBox(height: AppDimens.spaceS),
        const Text(AppStrings.eventPhotoHint, style: AppTextStyles.caption),
        const SizedBox(height: AppDimens.spaceL),
        LabeledField(
          label: AppStrings.eventNameLabel,
          child: TextField(
            controller: _name,
            onChanged: (text) => setState(() => _draft.name = text.trim()),
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.sentences,
            style: AppTextStyles.input,
            decoration: const InputDecoration(
              hintText: AppStrings.eventNameHint,
            ),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: LabeledField(
                label: AppStrings.eventDateLabel,
                child: PickerField(
                  value: _draft.date == null
                      ? null
                      : formatShortDate(_draft.date!),
                  hint: AppStrings.eventDateHint,
                  leading: const GradientIconBadge(
                    icon: Icons.calendar_month_rounded,
                  ),
                  onTap: _pickDate,
                ),
              ),
            ),
            const SizedBox(width: AppDimens.spaceM),
            Expanded(
              flex: 2,
              child: LabeledField(
                label: AppStrings.eventTimeLabel,
                child: PickerField(
                  value: _timeLabel,
                  hint: AppStrings.eventTimeHint,
                  leading: const GradientIconBadge(
                    icon: Icons.watch_later_rounded,
                    colors: [AppColors.secure, AppColors.secure],
                  ),
                  onTap: _pickTime,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimens.spaceL),
        LabeledField(
          label: AppStrings.eventVenueLabel,
          child: TextField(
            controller: _venue,
            onChanged: (text) => setState(() => _draft.venue = text.trim()),
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.words,
            style: AppTextStyles.input,
            decoration: const InputDecoration(
              hintText: AppStrings.eventVenueHint,
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppDimens.spaceM),
                child: GradientIconBadge(icon: Icons.place_rounded),
              ),
              prefixIconConstraints: BoxConstraints(),
            ),
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        LabeledField(
          label: AppStrings.eventCapacityLabel,
          child: TextField(
            controller: _capacity,
            onChanged: (text) =>
                setState(() => _draft.capacity = int.tryParse(text) ?? 0),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: AppTextStyles.input,
            decoration: InputDecoration(
              hintText: AppStrings.eventCapacityHint,
              suffixText: AppStrings.eventCapacitySuffix,
              suffixStyle: AppTextStyles.caption.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ],
      bottom: PrimaryButton(
        label: AppStrings.continueLabel,
        // Inactif tant qu'un champ marqué * est vide
        onPressed: _draft.hasRequiredInfo ? widget.onContinue : null,
      ),
    );
  }
}
