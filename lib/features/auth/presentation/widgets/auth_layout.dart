import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/widgets/app_logo.dart';

/// Mise en page commune des écrans d'authentification :
/// logo en haut, contenu, et pied de page collé en bas.
class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, required this.content, required this.footer});

  final List<Widget> content;
  final List<Widget> footer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // Le pied de page reste en bas quand il y a de la place, et défile sinon (clavier ouvert)
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(AppDimens.screenPadding),
                child: AutofillGroup(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: AppLogo(height: AppDimens.logoHeightLarge),
                      ),
                      const SizedBox(height: AppDimens.spaceXl * 2),
                      ...content,
                      const Spacer(),
                      const SizedBox(height: AppDimens.spaceL),
                      ...footer,
                    ],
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
