import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:mullak_app/feature/home/controller/home_controller.dart';

class HomeBinding extends Bindings {
   @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}