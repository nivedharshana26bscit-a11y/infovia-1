import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infovia/app.dart';
import 'package:infovia/core/constants/app_constants.dart';

void main() {
  testWidgets('Splash transitions to Login with validation and demo sign-in',
      (tester) async {
    await tester.pumpWidget(const InfoviaApp());

    // Splash screen appears first
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text('Preparing workspace...'), findsOneWidget);

    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Arrives at Login screen
    expect(find.text('Welcome back'), findsOneWidget);

    // Submitting empty form triggers validation messages
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pump();
    expect(find.text('Please enter your email address.'), findsOneWidget);
    expect(find.text('Please enter your password.'), findsOneWidget);

    // Enter valid demo credentials and sign in
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'demo@infovia.app');
    await tester.enterText(fields.at(1), 'Infovia@123');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    // Arrives at HomeScreen with personalized welcome, services & search
    expect(find.text('Welcome, Infovia Demo'), findsOneWidget);
    expect(find.text('Your Progress'), findsOneWidget);
    expect(find.text('Essential Services'), findsOneWidget);
    expect(find.text('Identity Document'), findsWidgets);
    expect(find.text('Residence Certificate'), findsWidgets);
    expect(find.text('Student Service'), findsWidgets);
    expect(find.text('Health Scheme'), findsWidgets);
    expect(find.textContaining('Eligibility:'), findsNWidgets(4));
    expect(find.textContaining('Qualification:'), findsNWidgets(4));
    expect(find.text('APPLICATION STEPS'), findsNWidgets(4));

    // Navigate to Identity Document detailed page and verify sections
    await tester.ensureVisible(find.text('Identity Document').last);
    await tester.tap(find.text('Identity Document').last);
    await tester.pumpAndSettle();
    expect(find.text('Purpose'), findsOneWidget);
    expect(find.text('Eligibility'), findsOneWidget);
    expect(find.text('Benefits'), findsOneWidget);
    expect(find.text('Required Documents'), findsOneWidget);
    expect(find.text('Application Procedure'), findsOneWidget);
    expect(find.text('0/5 ready'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('Quick Navigation'), findsOneWidget);
    expect(find.text('Featured Information'), findsOneWidget);
    expect(find.text('Smart Workspace'), findsOneWidget);

    // Search filters featured information cards and deep service fields
    await tester.enterText(
      find.widgetWithText(TextField, 'Search featured information...'),
      'birth certificate',
    );
    await tester.pump();
    expect(find.text('Identity Document'), findsWidgets);
    expect(find.textContaining('Eligibility:'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'Search featured information...'),
      'Security',
    );
    await tester.pump();
    expect(find.text('Secure Access'), findsOneWidget);
    expect(find.text('Smart Workspace'), findsNothing);

    // Navigate to Topics, Quiz, and Reference sections
    await tester.tap(find.text('Topics').first);
    await tester.pumpAndSettle();
    expect(find.text('Structured learning modules built for Infovia.'),
        findsOneWidget);

    await tester.tap(find.text('Quiz').first);
    await tester.pumpAndSettle();
    expect(find.text('Quick Quiz'), findsOneWidget);

    await tester.tap(find.text('Reference').first);
    await tester.pumpAndSettle();
    expect(find.text('Layout Breakpoints'), findsOneWidget);
  });

  testWidgets('Interactive document checklist works across categories',
      (tester) async {
    await tester.pumpWidget(const InfoviaApp());
    await tester.pumpAndSettle(const Duration(seconds: 3));

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'demo@infovia.app');
    await tester.enterText(fields.at(1), 'Infovia@123');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    await tester.ensureVisible(find.text('Checklist'));
    await tester.tap(find.text('Checklist'));
    await tester.pumpAndSettle();

    expect(find.text('Document Checklist'), findsOneWidget);
    expect(find.text('Overall Preparation'), findsOneWidget);
    expect(find.text('0 of 16 documents ready'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();
    expect(find.text('1 of 16 documents ready'), findsOneWidget);
  });

  testWidgets('Forgot password and registration navigation work',
      (tester) async {
    await tester.pumpWidget(const InfoviaApp());
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Open Forgot Password screen
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    expect(find.text('Reset your password'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'demo@infovia.app');
    await tester.tap(find.widgetWithText(FilledButton, 'Send Reset Link'));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(find.text('Back to Sign In'), findsOneWidget);

    await tester.tap(find.text('Back to Sign In'));
    await tester.pumpAndSettle();

    // Open Registration screen
    await tester.tap(find.text('Create one'));
    await tester.pumpAndSettle();
    expect(find.text('Create your account'), findsOneWidget);
  });
}
