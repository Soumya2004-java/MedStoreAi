import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medstoreai/app/pharma_app.dart';
import 'package:medstoreai/app/route_paths.dart';
import 'package:medstoreai/data/demo_doctors.dart';
import 'package:medstoreai/data/demo_medicines.dart';
import 'package:medstoreai/screens/checkout_screen.dart';
import 'package:medstoreai/screens/store_category_screen.dart';

void main() {
  testWidgets('main routes render without layout exceptions', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PharmaApp());
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.takeException(), isNull);

    final routes = <_RouteCase>[
      const _RouteCase(RoutePaths.welcome),
      const _RouteCase(RoutePaths.home),
      const _RouteCase(RoutePaths.login),
      const _RouteCase(RoutePaths.register),
      const _RouteCase(RoutePaths.patientProfile),
      const _RouteCase(RoutePaths.search),
      const _RouteCase(RoutePaths.list),
      const _RouteCase(
        RoutePaths.storeCategory,
        StoreCategoryArgs(title: 'All Products'),
      ),
      _RouteCase(RoutePaths.detail, demoMedicines.first),
      _RouteCase(RoutePaths.added, demoMedicines.first),
      const _RouteCase(RoutePaths.cart),
      const _RouteCase(RoutePaths.checkout, CheckoutArgs()),
      const _RouteCase(RoutePaths.success),
      const _RouteCase(RoutePaths.consult),
      const _RouteCase(RoutePaths.doctorList),
      _RouteCase(RoutePaths.doctorProfile, demoDoctors.first),
      _RouteCase(RoutePaths.consultStart, demoDoctors.first),
      _RouteCase(RoutePaths.doctorChat, demoDoctors.first),
      _RouteCase(RoutePaths.doctorVideo, demoDoctors.first),
      const _RouteCase(RoutePaths.doctorChats),
      const _RouteCase(RoutePaths.doctorPrescriptions),
      const _RouteCase(RoutePaths.offlineVisit),
      const _RouteCase(RoutePaths.wishlist),
      const _RouteCase(RoutePaths.orders),
      const _RouteCase(RoutePaths.orderTracking),
      const _RouteCase(RoutePaths.prescriptionScanner),
      const _RouteCase(RoutePaths.doctorDashboard),
      const _RouteCase(RoutePaths.adminPanel),
    ];

    for (final route in routes) {
      Navigator.of(tester.element(find.byType(Navigator))).pushNamed(
        route.name,
        arguments: route.arguments,
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final exception = tester.takeException();
      expect(exception, isNull, reason: 'Route ${route.name} overflowed');

      Navigator.of(tester.element(find.byType(Navigator))).pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
    }
  });
}

class _RouteCase {
  const _RouteCase(this.name, [this.arguments]);

  final String name;
  final Object? arguments;
}
