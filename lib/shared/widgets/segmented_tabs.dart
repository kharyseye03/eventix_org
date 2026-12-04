import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Onglets en pilule sur fond gris : l'onglet choisi ressort en blanc.
class SegmentedTabs extends StatelessWidget {
  const SegmentedTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppDurations.fast;

    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceXs),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Expanded(
              child: Semantics(
                button: true,
                selected: i == selectedIndex,
                child: GestureDetector(
                  onTap: () => onChanged(i),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: duration,
                    height: AppDimens.segmentHeight,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      // Le gris du fond, pas Colors.transparent (noir transparent) :
                      // sinon l'animation passe par un gris foncé
                      color: i == selectedIndex
                          ? AppColors.background
                          : AppColors.surface,
                      borderRadius: BorderRadius.circular(AppDimens.radiusS),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        labels[i],
                        maxLines: 1,
                        style: i == selectedIndex
                            ? AppTextStyles.captionStrong
                            : AppTextStyles.caption.copyWith(
                                color: AppColors.textSecondary,
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
