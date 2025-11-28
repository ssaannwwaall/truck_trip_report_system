import 'package:get/get.dart';
import 'app_routes.dart';
import '../../modules/splash/splash_screen.dart';
import '../../modules/splash/splash_controller.dart';
import '../../modules/auth/login/login_screen.dart';
import '../../modules/auth/login/login_controller.dart';
import '../../modules/auth/signup/signup_screen.dart';
import '../../modules/auth/signup/signup_controller.dart';
import '../../modules/auth/forgot_password/forgot_password_screen.dart';
import '../../modules/auth/forgot_password/forgot_password_controller.dart';
import '../../modules/home/home_screen.dart';
import '../../modules/home/home_controller.dart';
import '../../modules/trips/add_trip/add_trip_screen.dart';
import '../../modules/trips/add_trip/add_trip_controller.dart';
import '../../modules/trips/trip_details/trip_details_screen.dart';
import '../../modules/trips/trip_details/trip_details_controller.dart';
import '../../modules/trips/completed_trips/completed_trips_screen.dart';
import '../../modules/trips/completed_trips/completed_trips_controller.dart';
import '../../modules/settings/settings_screen.dart';
import '../../modules/settings/settings_controller.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => const SplashScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => SplashController())),
    ),
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LoginController())),
    ),
    GetPage(
      name: AppRoutes.SIGNUP,
      page: () => const SignupScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => SignupController())),
    ),
    GetPage(
      name: AppRoutes.FORGOT_PASSWORD,
      page: () => const ForgotPasswordScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ForgotPasswordController())),
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => HomeController())),
    ),
    GetPage(
      name: AppRoutes.ADD_TRIP,
      page: () => const AddTripScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => AddTripController())),
    ),
    GetPage(
      name: AppRoutes.TRIP_DETAILS,
      page: () => const TripDetailsScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => TripDetailsController())),
    ),
    GetPage(
      name: AppRoutes.COMPLETED_TRIPS,
      page: () => const CompletedTripsScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => CompletedTripsController())),
    ),
    GetPage(
      name: AppRoutes.SETTINGS,
      page: () => const SettingsScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => SettingsController())),
    ),
  ];
}