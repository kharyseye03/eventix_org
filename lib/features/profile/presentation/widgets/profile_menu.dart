import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/gradient_icon_badge.dart';

/// Une entrée du profil : pastille, titre, sous-titre et chevron.
class ProfileMenuItem {
  const ProfileMenuItem({
    required this.icon,
    required this.colors,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final List<Color> colors;
  final String title;
  final String subtitle;
}

/// Section du profil : surtitre puis entrées regroupées dans un bloc gris.
class ProfileMenuSection extends StatelessWidget {
  const ProfileMenuSection({
    super.key,
    required this.title,
    required this.items,
    required this.onTap,
  });

  final String title;
  final List<ProfileMenuItem> items;
  final ValueChanged<ProfileMenuItem> onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.overline.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: AppDimens.spaceS),
        Material(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimens.radiusL),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0)
                  const Divider(
                    height: 1,
                    indent: AppDimens.spaceM,
                    endIndent: AppDimens.spaceM,
                  ),
                _Row(item: items[i], onTap: () => onTap(items[i])),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.item, required this.onTap});

  final ProfileMenuItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppDimens.spaceM),
        child: Row(
          children: [
            GradientIconBadge(
              icon: item.icon,
              colors: item.colors,
              size: AppDimens.iconBadge,
              iconSize: AppDimens.iconSize,
              radius: AppDimens.radiusM,
            ),
            const SizedBox(width: AppDimens.spaceM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: AppTextStyles.bodyStrong),
                  const SizedBox(height: AppDimens.spaceXs),
                  Text(
                    item.subtitle,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppDimens.spaceS),
            const GradientIconBadge(
              icon: Icons.chevron_right_rounded,
              size: AppDimens.chevronBadge,
              iconSize: AppDimens.iconSizeXs,
              radius: AppDimens.spaceXs,
            ),
          ],
        ),
      ),
    );
  }
}
