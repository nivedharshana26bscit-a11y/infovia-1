import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infovia/app.dart';
import 'package:infovia/core/constants/app_constants.dart';

void main() {
  testWidgets('Splash screen displays and transitions to Infovia overview',
      (tester) async {
    await tester.pumpWidget(const InfoviaApp());

    // Verify splash screen content
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text('Preparing workspace...'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    // Wait for splash animation and fade transition to finish
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Verify arrival on HomeScreen overview
    expect(find.text('Welcome to ${AppConstants.appName}'), findsOneWidget);
    expect(find.text('Workspace Summary'), findsOneWidget);
    expect(find.text('Active Modules'), findsOneWidget);

    // Navigate to Explore via hero CTA
    await tester.tap(find.text('Explore Modules'));
    await tester.pumpAndSettle();

    expect(find.text('Explore Infovia'), findsOneWidget);
    expect(find.text('Color Palette'), findsOneWidget);

    // Filter by category
    await tester.tap(find.widgetWithText(ChoiceChip, 'Tools'));
    await tester.pumpAndSettle();

    expect(find.text('Metric Cards'), findsOneWidget);
    expect(find.text('Color Palette'), findsNothing);
  });
}
