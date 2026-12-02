import 'package:flutter_test/flutter_test.dart';

import 'package:eventix_org/core/constants/constants.dart';
import 'package:eventix_org/main.dart';
import 'package:eventix_org/shared/widgets/app_logo.dart';

void main() {
  testWidgets("L'app démarre et affiche le logo", (tester) async {
    await tester.pumpWidget(const EventixOrgApp());
    await tester.pumpAndSettle();

    expect(find.byType(AppLogo), findsOneWidget);
    expect(find.bySemanticsLabel(AppStrings.appName), findsOneWidget);
  });
}
