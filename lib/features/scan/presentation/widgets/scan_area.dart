import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';

/// Zone de scan : l'image de la caméra, le cadre jaune et la pastille « Scan automatique ».
class ScanArea extends StatelessWidget {
  const ScanArea({super.key, required this.camera});

  /// La caméra (ou, dans les tests, n'importe quel widget à sa place).
  final Widget camera;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: AppDimens.scanAreaAspect,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimens.radiusL),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: AppColors.cameraBackground, child: camera),
            const IgnorePointer(
              child: Padding(
                padding: EdgeInsets.all(AppDimens.scanCornerInset),
                child: CustomPaint(painter: _CornersPainter()),
              ),
            ),
            const Positioned(
              top: AppDimens.spaceM,
              left: AppDimens.spaceM,
              child: _AutoScanChip(),
            ),
          ],
        ),
      ),
    );
  }
}

class _AutoScanChip extends StatelessWidget {
  const _AutoScanChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.chipPaddingH,
        vertical: AppDimens.chipPaddingV,
      ),
      decoration: BoxDecoration(
        color: AppColors.cameraChip,
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: AppDimens.scanDot,
            height: AppDimens.scanDot,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppDimens.spaceS),
          Text(
            AppStrings.autoScan,
            style: AppTextStyles.overline.copyWith(color: AppColors.onDark),
          ),
        ],
      ),
    );
  }
}

/// Les quatre coins jaunes du cadre de visée.
class _CornersPainter extends CustomPainter {
  const _CornersPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = AppDimens.scanCornerWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    const l = AppDimens.scanCornerLength;
    final w = size.width;
    final h = size.height;

    final path = Path()
      // Haut gauche
      ..moveTo(0, l)
      ..lineTo(0, 0)
      ..lineTo(l, 0)
      // Haut droit
      ..moveTo(w - l, 0)
      ..lineTo(w, 0)
      ..lineTo(w, l)
      // Bas droit
      ..moveTo(w, h - l)
      ..lineTo(w, h)
      ..lineTo(w - l, h)
      // Bas gauche
      ..moveTo(l, h)
      ..lineTo(0, h)
      ..lineTo(0, h - l);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CornersPainter oldDelegate) => false;
}
