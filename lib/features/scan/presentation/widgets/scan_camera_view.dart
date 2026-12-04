import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/constants/constants.dart';

/// Caméra qui lit les QR codes, sans habillage (le cadre est posé par-dessus).
class ScanCameraView extends StatefulWidget {
  const ScanCameraView({super.key, required this.onCode});

  /// Reçoit le contenu brut de chaque QR lu.
  final ValueChanged<String> onCode;

  @override
  State<ScanCameraView> createState() => _ScanCameraViewState();
}

class _ScanCameraViewState extends State<ScanCameraView> {
  // noDuplicates : un même billet laissé devant la caméra n'est lu qu'une fois
  final _controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    final code = capture.barcodes.firstOrNull?.rawValue;
    if (code != null && code.isNotEmpty) widget.onCode(code);
  }

  @override
  Widget build(BuildContext context) {
    return MobileScanner(
      controller: _controller,
      onDetect: _onDetect,
      placeholderBuilder: (context) =>
          const ColoredBox(color: AppColors.cameraBackground),
      // Autorisation refusée ou caméra absente : on l'explique dans le cadre
      errorBuilder: (context, error) => ColoredBox(
        color: AppColors.cameraBackground,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.spaceXl),
            child: Text(
              AppStrings.cameraUnavailable,
              style: AppTextStyles.body.copyWith(color: AppColors.onDark),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
