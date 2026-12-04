import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventix_org/core/constants/constants.dart';
import 'package:eventix_org/features/profile/presentation/screens/profile_screen.dart';
import 'package:eventix_org/features/profile/presentation/widgets/profile_menu.dart';

void main() {
  testWidgets('le profil affiche le compte et ses entrées', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final opened = <ProfileMenuItem>[];
    var loggedOut = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProfileScreen(
            teamName: 'Équipe de contrôle',
            email: 'agent@example.com',
            onOpenItem: opened.add,
            onLogout: () => loggedOut = true,
          ),
        ),
      ),
    );

    expect(find.text(AppStrings.profileTitle), findsOneWidget);
    expect(find.text('Équipe de contrôle'), findsOneWidget);
    expect(find.text('agent@example.com'), findsOneWidget);

    await tester.tap(find.text(AppStrings.notifications));
    expect(opened.single.title, AppStrings.notifications);

    final last = find.text(AppStrings.accessProblem);
    await tester.ensureVisible(last);
    await tester.pumpAndSettle();
    await tester.tap(last);
    expect(opened.last.title, AppStrings.accessProblem);

    final logout = find.text(AppStrings.logout);
    await tester.ensureVisible(logout);
    await tester.pumpAndSettle();
    await tester.tap(logout);
    expect(loggedOut, isTrue);
  });
}
