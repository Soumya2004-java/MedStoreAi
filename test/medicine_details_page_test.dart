import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medstoreai/app/app_theme.dart';
import 'package:medstoreai/controllers/cart_controller.dart';
import 'package:medstoreai/data/demo_medicines.dart';
import 'package:medstoreai/screens/medicine_detail_screen.dart';

void main() {
  Future<void> pumpDetails(
    WidgetTester tester, {
    required ThemeData theme,
    required Size size,
  }) async {
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(
      CartScope(
        controller: CartController(),
        child: MaterialApp(
          theme: theme,
          home: MedicineDetailsPage(medicine: demoMedicines.first),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('medicine details adapts in light mode on a phone', (
    tester,
  ) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await pumpDetails(
      tester,
      theme: AppTheme.light(),
      size: const Size(390, 844),
    );

    expect(find.text('Paracetamol (Acetaminophen)'), findsOneWidget);
    expect(find.text('Add to cart'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -480));
    await tester.pump();
    expect(find.text('Highlights'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('medicine details adapts in dark mode on a tablet', (
    tester,
  ) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await pumpDetails(
      tester,
      theme: AppTheme.dark(),
      size: const Size(820, 1180),
    );

    expect(find.text('Pain & Fever · Generic'), findsOneWidget);
    expect(find.text('Inclusive of all taxes'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
