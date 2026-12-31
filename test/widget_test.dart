import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infovia/app.dart';
import 'package:infovia/core/constants/app_constants.dart';

void main() {
  testWidgets('Infovia overview renders and navigates across tabs',
      (tester) async {
    await tester.pumpWidget(const InfoviaApp());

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

    // Navigate to Settings and switch theme mode
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Theme Mode'), findsOneWidget);
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    expect(find.text('About'), findsOneWidget);
  });
}
