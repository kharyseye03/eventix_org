import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'fade_slide_in.dart';

/// En-tête d'écran : surtitre facultatif, grand titre et explication.
class PageHeader extends StatelessWidget {
  const PageHeader({
    super.key,
    this.overline,
    required this.title,
    required this.subtitle,
  });

  final String? overline;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (overline != null) ...[
          FadeSlideIn(child: Text(overline!, style: AppTextStyles.overline)),
          const SizedBox(height: AppDimens.spaceS),
        ],
        FadeSlideIn(
          order: 1,
          child: Text(title, style: AppTextStyles.headline),
        ),
        const SizedBox(height: AppDimens.spaceM),
        FadeSlideIn(order: 2, child: Text(subtitle, style: AppTextStyles.body)),
      ],
    );
  }
}
