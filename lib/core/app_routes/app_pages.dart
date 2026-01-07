import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:mullak_app/core/app_routes/app_routes.dart';
import 'package:mullak_app/feature/bottom_nav/bindings/bottom_nav_binding.dart';
import 'package:mullak_app/feature/bottom_nav/view/bottom_nav_screen.dart';
import 'package:mullak_app/feature/home/binding/home_binding.dart';
import 'package:mullak_app/feature/home/view/home_screen.dart';
import 'package:mullak_app/feature/sign_in/binding/sign_in_binding.dart';
import 'package:mullak_app/feature/sign_in/view/sign_in_screen.dart';
import 'package:mullak_app/feature/sign_up/binding/sign_up_binding.dart';
import 'package:mullak_app/feature/sign_up/view/sign_up_screen.dart';
import 'package:mullak_app/feature/splash_screen/bindings/splash_screen_binding.dart';
import 'package:mullak_app/feature/splash_screen/view/splash_screen.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splashScreen,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.signInScreen,
      page: () => SignInScreen(),
      binding: SignInBinding(),
    ),
    GetPage(
      name: AppRoutes.signUpScreen,
      page: () => SignUpScreen(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: AppRoutes.bottomNavScreen,
      page: () => BottomNavScreen(),
      binding: BottomNavBinding(),
    ),
    GetPage(
      name: AppRoutes.homeScreen,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),
  ];
}
