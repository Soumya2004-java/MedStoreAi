import 'package:flutter/material.dart';

import '../controllers/cart_controller.dart';
import '../data/repositories/doctor_repository.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/medicine_repository.dart';
import '../data/repositories/ai_assistant_repository.dart';
import 'app_services.dart';
import 'app_routes.dart';
import 'app_scroll_behavior.dart';
import 'app_theme.dart';
import 'route_paths.dart';

class PharmaApp extends StatefulWidget {
  const PharmaApp({super.key});

  @override
  State<PharmaApp> createState() => _PharmaAppState();
}

class _PharmaAppState extends State<PharmaApp> {
  late final CartController _cartController;
  late final AppServices _services;

  @override
  void initState() {
    super.initState();
    _cartController = CartController();
    _services = AppServices(
      medicineRepository: MedicineRepository(),
      doctorRepository: DoctorRepository(),
      authRepository: AuthRepository(),
      aiAssistantRepository: AiAssistantRepository(),
    );
  }

  @override
  void dispose() {
    _cartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CartScope(
      controller: _cartController,
      child: AppServicesScope(
        services: _services,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'MedStoreAI',
          scrollBehavior: const AppScrollBehavior(),
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: ThemeMode.system,
          themeAnimationDuration: const Duration(milliseconds: 260),
          themeAnimationCurve: Curves.easeOutCubic,
          initialRoute: RoutePaths.splash,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        ),
      ),
    );
  }
}
