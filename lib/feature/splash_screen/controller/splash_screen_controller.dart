import 'package:get/get.dart';
import 'package:mullak_app/core/app_routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
     print("SplashController onInit called");
    init();
  }

  void init() async {
    print("Waiting...");
    await Future.delayed(const Duration(seconds: 2));
     print("Navigating now");
    // Navigate to next screen
    Get.offNamed(AppRoutes.signInScreen);  
  }
}
