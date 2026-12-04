import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../events/data/models/event.dart';
import '../../data/models/scan_result.dart';
import '../widgets/active_event_header.dart';
import '../widgets/entry_counter_card.dart';
import '../widgets/scan_area.dart';
import '../widgets/scan_camera_view.dart';
import '../widgets/scan_result_view.dart';

/// Scan des billets à l'entrée de l'événement actif.
/// Après une lecture, le verdict remplace la caméra jusqu'à ce qu'on relance le scan.
class ScanScreen extends StatelessWidget {
  const ScanScreen({
    super.key,
    required this.event,
    required this.entries,
    required this.result,
    required this.onChangeEvent,
    required this.onCodeScanned,
    required this.onResume,
    this.cameraBuilder,
  });

  final Event event;

  /// Entrées validées, y compris celles de la session en cours.
  final int entries;

  /// Verdict du dernier scan ; null tant qu'on scanne.
  final ScanResult? result;
  final VoidCallback onChangeEvent;
  final ValueChanged<String> onCodeScanned;
  final VoidCallback onResume;

  /// Remplace la vraie caméra (tests) ; par défaut, la caméra du téléphone.
  final Widget Function(ValueChanged<String> onCode)? cameraBuilder;

  @override
  Widget build(BuildContext context) {
    final header = ActiveEventHeader(
      event: event,
      onChangeEvent: onChangeEvent,
    );
    final result = this.result;

    if (result != null) {
      return SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppDimens.screenPadding),
                children: [
                  header,
                  const SizedBox(height: AppDimens.spaceL),
                  ScanResultView(
                    result: result,
                    entries: entries,
                    total: event.paidCount,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimens.screenPadding,
                0,
                AppDimens.screenPadding,
                AppDimens.spaceM,
              ),
              child: PrimaryButton(
                label: result.outcome == ScanOutcome.accepted
                    ? AppStrings.scanNext
                    : AppStrings.resumeScan,
                onPressed: onResume,
              ),
            ),
          ],
        ),
      );
    }

    // La caméra n'est construite que pendant le scan : elle s'éteint sur le verdict
    final camera =
        cameraBuilder?.call(onCodeScanned) ??
        ScanCameraView(onCode: onCodeScanned);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppDimens.screenPadding),
        children: [
          header,
          const SizedBox(height: AppDimens.spaceL),
          EntryCounterCard(
            entries: entries,
            total: event.paidCount,
            // shortcut: porte fixée, à recevoir de l'API avec la session de contrôle
            gate: AppStrings.mainGate,
          ),
          const SizedBox(height: AppDimens.spaceL),
          ScanArea(camera: camera),
          const SizedBox(height: AppDimens.spaceL),
          const Text(
            AppStrings.scanInstruction,
            style: AppTextStyles.bodyStrong,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimens.spaceXs),
          const Text(
            AppStrings.scanHint,
            style: AppTextStyles.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
