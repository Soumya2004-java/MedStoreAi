import 'package:flutter/widgets.dart';

import '../data/repositories/doctor_repository.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/medicine_repository.dart';
import '../data/repositories/ai_assistant_repository.dart';

class AppServices {
  const AppServices({
    required this.medicineRepository,
    required this.doctorRepository,
    required this.authRepository,
    required this.aiAssistantRepository,
  });

  final MedicineRepository medicineRepository;
  final DoctorRepository doctorRepository;
  final AuthRepository authRepository;
  final AiAssistantRepository aiAssistantRepository;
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
