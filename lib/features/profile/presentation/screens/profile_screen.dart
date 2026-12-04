import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../widgets/profile_menu.dart';

/// Onglet « Profil » : compte de l'équipe, préférences et aide.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.teamName,
    required this.email,
    required this.onOpenItem,
    required this.onLogout,
  });

  final VoidCallback onLogout;

  final String teamName;
  final String email;

  /// Entrée touchée (Mes informations, Notifications…).
  final ValueChanged<ProfileMenuItem> onOpenItem;

  static const _account = [
    ProfileMenuItem(
      icon: Icons.person_rounded,
      colors: AppColors.infoGradient,
      title: AppStrings.myInfo,
      subtitle: AppStrings.myInfoHint,
    ),
    ProfileMenuItem(
      icon: Icons.lock_rounded,
      colors: AppColors.secureGradient,
      title: AppStrings.passwordSecurity,
      subtitle: AppStrings.passwordSecurityHint,
    ),
  ];

  static const _preferences = [
    ProfileMenuItem(
      icon: Icons.notifications_rounded,
      colors: AppColors.iconGradient,
      title: AppStrings.notifications,
      subtitle: AppStrings.notificationsHint,
    ),
    ProfileMenuItem(
      icon: Icons.translate_rounded,
      colors: AppColors.secureGradient,
      title: AppStrings.appLanguage,
      subtitle: AppStrings.french,
    ),
  ];

  static const _help = [
    ProfileMenuItem(
      icon: Icons.headset_mic_rounded,
      colors: AppColors.infoGradient,
      title: AppStrings.contactSupport,
      subtitle: AppStrings.contactSupportHint,
    ),
    ProfileMenuItem(
      icon: Icons.help_rounded,
      colors: AppColors.infoGradient,
      title: AppStrings.helpCenter,
      subtitle: AppStrings.helpCenterHint,
    ),
    ProfileMenuItem(
      icon: Icons.report_rounded,
      colors: AppColors.iconGradient,
      title: AppStrings.accessProblem,
      subtitle: AppStrings.accessProblemHint,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppDimens.screenPadding),
        children: [
          const Text(AppStrings.profileTitle, style: AppTextStyles.headline),
          const SizedBox(height: AppDimens.spaceS),
          const Text(AppStrings.profileSubtitle, style: AppTextStyles.body),
          const SizedBox(height: AppDimens.spaceL),
          Container(
            padding: const EdgeInsets.all(AppDimens.spaceM),
            decoration: BoxDecoration(
              color: AppColors.dark,
              borderRadius: BorderRadius.circular(AppDimens.radiusL),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        AppStrings.teamAccountOverline,
                        style: AppTextStyles.overline.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    Container(
                      width: AppDimens.accountAccentWidth,
                      height: AppDimens.accountAccentHeight,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(
                          AppDimens.radiusPill,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimens.spaceS),
                Text(
                  teamName,
                  style: AppTextStyles.eventTitle.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                const SizedBox(height: AppDimens.spaceS),
                Text(
                  email,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.spaceL),
          ProfileMenuSection(
            title: AppStrings.myAccountOverline,
            items: _account,
            onTap: onOpenItem,
          ),
          const SizedBox(height: AppDimens.spaceL),
          ProfileMenuSection(
            title: AppStrings.preferencesOverline,
            items: _preferences,
            onTap: onOpenItem,
          ),
          const SizedBox(height: AppDimens.spaceL),
          ProfileMenuSection(
            title: AppStrings.helpOverline,
            items: _help,
            onTap: onOpenItem,
          ),
          const SizedBox(height: AppDimens.spaceL),
          OutlinedButton.icon(
            onPressed: onLogout,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.error,
              side: const BorderSide(color: AppColors.errorBorder),
            ),
            icon: const Icon(Icons.logout_rounded, size: AppDimens.iconSize),
            label: const Text(AppStrings.logout),
          ),
        ],
      ),
    );
  }
}
