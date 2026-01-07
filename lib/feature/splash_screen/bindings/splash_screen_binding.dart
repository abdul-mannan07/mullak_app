import 'package:get/get.dart';
import 'package:mullak_app/feature/splash_screen/controller/splash_screen_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    print("SplashBinding.dependencies called"); // debug log
        Get.put<SplashController>(SplashController());
   // Get.lazyPut<SplashController>(() => SplashController());
  }
}
