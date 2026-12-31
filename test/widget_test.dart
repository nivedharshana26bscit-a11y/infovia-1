import 'package:flutter_test/flutter_test.dart';
import 'package:infovia/app.dart';
import 'package:infovia/core/constants/app_constants.dart';

void main() {
  testWidgets('Infovia initial home screen renders cleanly', (tester) async {
    await tester.pumpWidget(const InfoviaApp());

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text('Welcome to ${AppConstants.appName}'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Clean Structure'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pump();

    expect(
      find.text('Infovia is initialized and ready to build.'),
      findsOneWidget,
    );
  });
}
