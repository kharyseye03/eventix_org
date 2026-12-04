import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/gradient_icon_badge.dart';

/// Photo de l'événement en bandeau, avec le bouton « Modifier » posé dessus.
class EventPhotoField extends StatelessWidget {
  const EventPhotoField({super.key, required this.image, required this.onEdit});

  /// Chemin de l'image (AppAssets).
  final String image;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: AppDimens.eventPhotoAspect,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(image, fit: BoxFit.cover),
            Positioned(
              right: AppDimens.spaceS,
              bottom: AppDimens.spaceS,
              child: Material(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppDimens.radiusS),
                child: InkWell(
                  onTap: onEdit,
                  borderRadius: BorderRadius.circular(AppDimens.radiusS),
                  child: const Padding(
                    padding: EdgeInsets.all(AppDimens.spaceXs),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GradientIconBadge(icon: Icons.photo_camera_rounded),
                        SizedBox(width: AppDimens.spaceS),
                        Text(
                          AppStrings.editPhoto,
                          style: AppTextStyles.captionStrong,
                        ),
                        SizedBox(width: AppDimens.spaceS),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
