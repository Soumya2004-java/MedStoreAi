import 'package:flutter/widgets.dart';

import '../data/repositories/doctor_repository.dart';
import '../data/repositories/medicine_repository.dart';

class AppServices {
  const AppServices({
    required this.medicineRepository,
    required this.doctorRepository,
  });

  final MedicineRepository medicineRepository;
  final DoctorRepository doctorRepository;
}

class AppServicesScope extends InheritedWidget {
  const AppServicesScope({
    super.key,
    required this.services,
    required super.child,
  });

  final AppServices services;

  static AppServices of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<AppServicesScope>();
    assert(scope != null, 'AppServicesScope not found in widget tree');
    return scope!.services;
  }

  @override
  bool updateShouldNotify(AppServicesScope oldWidget) {
    return services != oldWidget.services;
  }
}
