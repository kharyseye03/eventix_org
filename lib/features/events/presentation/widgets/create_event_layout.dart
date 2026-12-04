import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/app_back_button.dart';
import 'create_event_steps.dart';

/// Mise en page commune des étapes de création d'un événement :
/// retour + titre, étapes, contenu qui défile, et bouton fixé en bas.
class CreateEventLayout extends StatelessWidget {
  const CreateEventLayout({
    super.key,
    required this.stepIndex,
    required this.onBack,
    required this.content,
    required this.bottom,
    this.title = AppStrings.newEventTitle,
  });

  /// Titre à côté du bouton retour (« Nouvel événement », « Type de ticket »…).
  final String title;

  final int stepIndex;
  final VoidCallback onBack;
  final List<Widget> content;
  final Widget bottom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimens.screenPadding,
                AppDimens.spaceM,
                AppDimens.screenPadding,
                0,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      AppBackButton(onPressed: onBack),
                      const SizedBox(width: AppDimens.spaceM),
                      Expanded(child: Text(title, style: AppTextStyles.title)),
                    ],
                  ),
                  const SizedBox(height: AppDimens.spaceM),
                  CreateEventSteps(currentIndex: stepIndex),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppDimens.screenPadding),
                children: content,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimens.screenPadding,
                0,
                AppDimens.screenPadding,
                AppDimens.screenPadding,
              ),
              child: bottom,
            ),
          ],
        ),
      ),
    );
  }
}
