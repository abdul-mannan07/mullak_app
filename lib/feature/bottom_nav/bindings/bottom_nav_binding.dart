import 'package:get/get.dart';
import 'package:mullak_app/feature/bottom_nav/controller/bottom_nav_controller.dart';
import 'package:mullak_app/feature/home/controller/home_controller.dart';

class BottomNavBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavController>(() => BottomNavController());
    Get.lazyPut(() => HomeController()); // add this
    // Get.lazyPut(() => CommunityController()); // add this
    // Get.lazyPut(() => ProfileController()); // add this
  }
}
