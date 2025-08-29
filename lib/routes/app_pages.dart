import 'package:get/get.dart';
import 'package:nexus_customer_app/View/auth_screens/TermsCondition_Screen.dart';
import 'package:nexus_customer_app/View/auth_screens/Walkthrough1_Screen.dart';
import 'package:nexus_customer_app/View/auth_screens/controller/auth_controller.dart';
import 'package:nexus_customer_app/View/auth_screens/login-screen.dart';
import 'package:nexus_customer_app/View/auth_screens/register_screen.dart';
import 'package:nexus_customer_app/View/auth_screens/splash_screen.dart';
import 'package:nexus_customer_app/View/auth_screens/welcome_screen.dart';
import 'package:nexus_customer_app/View/map.dart';
import 'package:nexus_customer_app/binding/auth_binding.dart';
import 'package:nexus_customer_app/binding/destination_binding.dart';

import '../View/auth_screens/forgotOTP.dart';
import '../View/auth_screens/forgotPassword_Screen.dart';
import '../View/where_to_go/destination/add_home.dart';
import '../View/where_to_go/destination/add_work.dart';
import '../View/where_to_go/destination/destination.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.walkThrought,
      page: () =>  Walkthrough1(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.welcome,
      page: () =>  WelcomeScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginScreen(),
      binding: AuthBinding(),

    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.termAndConditions,
      page: () => TermsAndConditionsScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => forgotPassword(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.forgotOtp,
      page: () => ForgotOTPScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.map,
      page: () => StyledMapScreen(),
    ),
    GetPage(
      name: AppRoutes.destinationScreen,
      page: () => DestinationScreen(),
      binding: DestinationBinding(),
    ),
    GetPage(
      name: AppRoutes.addHome,
      page: () => AddHome(),
      binding: DestinationBinding(),
    ),
    GetPage(
      name: AppRoutes.addWork,
      page: () => AddWork(),
      binding: DestinationBinding(),
    ),
  ];
}