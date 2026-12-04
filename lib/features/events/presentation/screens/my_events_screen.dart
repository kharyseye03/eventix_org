import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/app_logo.dart';
import '../../../../shared/widgets/page_header.dart';
import '../widgets/empty_events.dart';

/// « Vos événements » : la liste de l'équipe, vide pour le moment.
/// Affiché quand aucun événement n'est lié, ou ouvert depuis « Ajouter un événement ».
class MyEventsScreen extends StatelessWidget {
  const MyEventsScreen({super.key, required this.onCreateEvent});

  final VoidCallback onCreateEvent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(AppDimens.screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: AppLogo(height: AppDimens.logoHeightLarge),
                    ),
                    const SizedBox(height: AppDimens.spaceXl),
                    const PageHeader(
                      title: AppStrings.emptyEventsTitle,
                      subtitle: AppStrings.emptyEventsSubtitle,
                    ),
                    const Spacer(),
                    const SizedBox(height: AppDimens.spaceXl),
                    EmptyEvents(onAddEvent: onCreateEvent),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
