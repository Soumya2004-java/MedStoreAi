// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:medstoreai/app/pharma_app.dart';

void main() {
  testWidgets('App boots to splash then onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PharmaApp());

    // Initial route is splash.
    expect(find.text('MedStoreAI'), findsOneWidget);

    // Splash auto-navigates after 1400ms to onboarding. Avoid pumpAndSettle
    // because the app has continuous animations.
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Consult verified doctors instantly'), findsOneWidget);
  });
}
