import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/count_formatter.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/formatters/senegal_phone_formatter.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../data/models/new_event_draft.dart';
import '../../data/models/payment_channel.dart';
import '../widgets/commission_dialog.dart';
import '../widgets/create_event_layout.dart';

/// Création d'un événement, étape 4 : récapitulatif avant la création.
class CreateEventReviewScreen extends StatelessWidget {
  const CreateEventReviewScreen({
    super.key,
    required this.draft,
    required this.onBack,
    required this.onEditPayments,
    required this.onCreate,
  });

  final NewEventDraft draft;
  final VoidCallback onBack;
  final VoidCallback onEditPayments;

  /// Appelé une fois les conditions de création acceptées.
  final VoidCallback onCreate;

  Future<void> _confirm(BuildContext context) async {
    // L'exemple de commission prend le prix du premier type de ticket
    final accepted = await showCommissionDialog(
      context,
      examplePrice: draft.ticketTypes.firstOrNull?.price,
    );
    if (accepted) onCreate();
  }

  static final _secondary = AppTextStyles.caption.copyWith(
    color: AppColors.textSecondary,
  );
  static final _overline = AppTextStyles.overline.copyWith(
    color: AppColors.textSecondary,
  );

  String get _dateLine {
    final date = draft.date;
    final time = draft.time;
    if (date == null) return AppStrings.notProvided;
    final day = formatShortDate(date);
    return time == null
        ? day
        : '$day${AppStrings.dot}${formatHourMinute(time.hour, time.minute)}';
  }

  String _orNotProvided(String text) =>
      text.isEmpty ? AppStrings.notProvided : text;

  @override
  Widget build(BuildContext context) {
    final capacity = draft.capacity;
    final assigned = draft.assigned;
    final places = formatCount(
      capacity,
      AppStrings.placeOne,
      AppStrings.placesSuffix,
    );
    final unassigned = capacity - assigned;

    return CreateEventLayout(
      stepIndex: 3,
      onBack: onBack,
      content: [
        const Text(AppStrings.reviewTitle, style: AppTextStyles.eventTitle),
        const SizedBox(height: AppDimens.spaceS),
        const Text(AppStrings.reviewSubtitle, style: AppTextStyles.body),
        const SizedBox(height: AppDimens.spaceL),
        _Panel(
          child: Column(
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppDimens.radiusS),
                    // shortcut: photo d'exemple, comme à l'étape « Infos »,
                    // à remplacer par la photo choisie avec le sélecteur d'image
                    child: Image.asset(
                      AppAssets.eventElectro,
                      width: AppDimens.eventThumb,
                      height: AppDimens.eventThumb,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: AppDimens.spaceM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _orNotProvided(draft.name),
                          style: AppTextStyles.title,
                        ),
                        const SizedBox(height: AppDimens.spaceXs),
                        Text(_dateLine, style: _secondary),
                        const SizedBox(height: AppDimens.spaceXs),
                        Text(_orNotProvided(draft.venue), style: _secondary),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: AppDimens.spaceL),
              Row(
                children: [
                  Expanded(
                    child: Text(AppStrings.totalCapacity, style: _secondary),
                  ),
                  Text(places, style: AppTextStyles.bodyStrong),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        Row(
          children: [
            Expanded(
              child: Text(AppStrings.ticketingOverline, style: _overline),
            ),
            Text(
              formatCount(
                draft.ticketTypes.length,
                AppStrings.typeOne,
                AppStrings.typeMany,
              ),
              style: AppTextStyles.captionStrong.copyWith(
                color: AppColors.primaryDark,
              ),
            ),
          ],
        ),
        for (final type in draft.ticketTypes) ...[
          const SizedBox(height: AppDimens.spaceM),
          Row(
            children: [
              Expanded(
                child: Text(
                  _orNotProvided(type.name),
                  style: AppTextStyles.cardTitle,
                ),
              ),
              Text(formatPrice(type.price), style: AppTextStyles.bodyStrong),
            ],
          ),
          const SizedBox(height: AppDimens.spaceXs),
          Text(
            formatCount(
              type.quota,
              AppStrings.ticketOne,
              AppStrings.ticketMany,
            ),
            style: _secondary,
          ),
        ],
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
              Text(
                '${formatCount(assigned, AppStrings.ticketOne, AppStrings.ticketMany)}'
                '${AppStrings.dot}$places',
                style: AppTextStyles.cardTitle,
              ),
              const SizedBox(height: AppDimens.spaceXs),
              Text(
                switch (unassigned) {
                  0 => AppStrings.capacityFullyAssigned,
                  < 0 => AppStrings.overCapacity,
                  _ =>
                    '${formatCount(unassigned, AppStrings.unassignedPlaceOne, AppStrings.unassignedPlaceMany)}.',
                },
                style: AppTextStyles.caption.copyWith(
                  color: unassigned < 0
                      ? AppColors.error
                      : AppColors.primaryDark,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimens.spaceL),
        _Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      AppStrings.paymentReceptionOverline,
                      style: _overline,
                    ),
                  ),
                  TextButton(
                    onPressed: onEditPayments,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      textStyle: AppTextStyles.captionStrong,
                      foregroundColor: AppColors.primaryDark,
                    ),
                    child: const Text(AppStrings.edit),
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.spaceS),
              if (draft.payments.isEmpty)
                Text(AppStrings.noPaymentChannel, style: _secondary)
              else
                // Dans l'ordre de l'étape Paiement, pas dans l'ordre d'activation
                for (final channel in PaymentChannel.values.where(
                  draft.payments.containsKey,
                ))
                  Padding(
                    padding: const EdgeInsets.only(top: AppDimens.spaceXs),
                    child: Text(
                      '${channel.label}${AppStrings.dot}'
                      '${AppStrings.senegalDialCode} ${maskSenegalPhone(draft.payments[channel]!)}',
                      style: AppTextStyles.captionStrong,
                    ),
                  ),
            ],
          ),
        ),
      ],
      bottom: PrimaryButton(
        label: AppStrings.createEvent,
        onPressed: () => _confirm(context),
      ),
    );
  }
}

/// Bloc gris arrondi du récapitulatif.
class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
      ),
      child: child,
    );
  }
}
