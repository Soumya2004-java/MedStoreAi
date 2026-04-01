import 'package:flutter/material.dart';

import '../data/demo_doctors.dart';
import '../models/doctor.dart';
import '../models/medicine.dart';
import '../screens/add_to_cart_screen.dart';
import '../screens/admin_panel_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/checkout_screen.dart';
import '../screens/common_widgets_screen.dart';
import '../screens/consult_doctor_screen.dart';
import '../screens/consultation_start_screen.dart';
import '../screens/doctor_chat_screen.dart';
import '../screens/doctor_chats_overview_screen.dart';
import '../screens/doctor_dashboard_screen.dart';
import '../screens/doctor_list_screen.dart';
import '../screens/doctor_prescriptions_screen.dart';
import '../screens/doctor_profile_screen.dart';
import '../screens/doctor_video_screen.dart';
import '../screens/login_screen.dart';
import '../screens/main_navigation_screen.dart';
import '../screens/medicine_detail_screen.dart';
import '../screens/medicine_list_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/order_placed_screen.dart';
import '../screens/order_tracking_screen.dart';
import '../screens/orders_screen.dart';
import '../screens/offline_visit_booking_screen.dart';
import '../screens/patient_profile_screen.dart';
import '../screens/prescription_scanner_screen.dart';
import '../screens/register_screen.dart';
import '../screens/search_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/store_category_screen.dart';
import '../screens/welcome_screen.dart';
import '../screens/wishlist_screen.dart';
import 'route_paths.dart';

class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutePaths.splash:
        return _buildRoute(settings, const SplashScreen());
      case RoutePaths.onboarding:
        return _buildRoute(settings, const OnboardingScreen());
      case RoutePaths.welcome:
        return _buildRoute(settings, const WelcomeScreen());
      case RoutePaths.home:
        final initialIndex = (settings.arguments as int?) ?? 0;
        return _buildRoute(
          settings,
          MainNavigationScreen(initialIndex: initialIndex),
        );
      case RoutePaths.login:
        return _buildRoute(settings, const LoginScreen());
      case RoutePaths.register:
        return _buildRoute(settings, const RegisterScreen());
      case RoutePaths.patientProfile:
        return _buildRoute(settings, const PatientProfileScreen());
      case RoutePaths.search:
        return _buildRoute(settings, const SearchScreen());
      case RoutePaths.list:
        return _buildRoute(settings, const MedicineListScreen());
      case RoutePaths.storeCategory:
        final args =
            settings.arguments as StoreCategoryArgs? ??
            const StoreCategoryArgs(title: 'All Products');
        return _buildRoute(settings, StoreCategoryScreen(args: args));
      case RoutePaths.detail:
        final medicine = settings.arguments as Medicine;
        return _buildRoute(settings, MedicineDetailScreen(medicine: medicine));
      case RoutePaths.added:
        final medicine = settings.arguments as Medicine;
        return _buildRoute(settings, AddToCartScreen(medicine: medicine));
      case RoutePaths.cart:
        return _buildRoute(settings, const CartScreen());
      case RoutePaths.checkout:
        final args = settings.arguments;
        final checkoutArgs = args is CheckoutArgs
            ? args
            : CheckoutArgs(jumpToPayment: args as bool? ?? false);
        return _buildRoute(
          settings,
          CheckoutScreen(
            jumpToPayment: checkoutArgs.jumpToPayment,
            couponRate: checkoutArgs.couponRate,
            couponCode: checkoutArgs.couponCode,
          ),
        );
      case RoutePaths.success:
        return _buildRoute(settings, const OrderPlacedScreen());
      case RoutePaths.widgets:
        return _buildRoute(settings, const CommonWidgetsScreen());
      case RoutePaths.consult:
        return _buildRoute(settings, const ConsultDoctorScreen());
      case RoutePaths.doctorList:
        return _buildRoute(settings, const DoctorListScreen());
      case RoutePaths.doctorProfile:
        final doctor = settings.arguments as Doctor? ?? demoDoctors.first;
        return _buildRoute(settings, DoctorProfileScreen(doctor: doctor));
      case RoutePaths.consultStart:
        final doctor = settings.arguments as Doctor? ?? demoDoctors.first;
        return _buildRoute(settings, ConsultationStartScreen(doctor: doctor));
      case RoutePaths.doctorChat:
        final doctor = settings.arguments as Doctor? ?? demoDoctors.first;
        return _buildRoute(settings, DoctorChatScreen(doctor: doctor));
      case RoutePaths.doctorVideo:
        final doctor = settings.arguments as Doctor? ?? demoDoctors.first;
        return _buildRoute(settings, DoctorVideoScreen(doctor: doctor));
      case RoutePaths.doctorChats:
        return _buildRoute(settings, const DoctorChatsOverviewScreen());
      case RoutePaths.doctorPrescriptions:
        return _buildRoute(settings, const DoctorPrescriptionsScreen());
      case RoutePaths.offlineVisit:
        return _buildRoute(settings, const OfflineVisitBookingScreen());
      case RoutePaths.wishlist:
        return _buildRoute(settings, const WishlistScreen());
      case RoutePaths.orders:
        return _buildRoute(settings, const OrdersScreen());
      case RoutePaths.orderTracking:
        return _buildRoute(settings, const OrderTrackingScreen());
      case RoutePaths.prescriptionScanner:
        return _buildRoute(settings, const PrescriptionScannerScreen());
      case RoutePaths.doctorDashboard:
        return _buildRoute(settings, const DoctorDashboardScreen());
      case RoutePaths.adminPanel:
        return _buildRoute(settings, const AdminPanelScreen());
      default:
        return _buildRoute(settings, const SplashScreen());
    }
  }

  static PageRouteBuilder<dynamic> _buildRoute(
    RouteSettings settings,
    Widget child,
  ) {
    return PageRouteBuilder<dynamic>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 420),
    );
  }
}
