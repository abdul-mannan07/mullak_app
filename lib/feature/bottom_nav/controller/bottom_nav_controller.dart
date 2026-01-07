import 'package:get/get.dart';
import 'package:mullak_app/core/const/app_images.dart';
import 'package:mullak_app/feature/chat/view/chat_screen.dart';
import 'package:mullak_app/feature/home/view/home_screen.dart';


class BottomNavController extends GetxController {
  var currentIndex = 0.obs;
  void changeTab(int index) {
    currentIndex.value = index;
  }

  final iconList = [
    AppImages.home,
    AppImages.chat,
    // AppImages.menu,
    // AppImages.setting,
    // AppImages.profileNav,
  ];
  final selectedIconList = [
    AppImages.homeSelected,
    AppImages.chatSelected,
    // AppImages.menuSelected,
    // AppImages.settingSelected,
    // AppImages.profileNavSelected,
  ];

  final tabScreens = [
    HomeScreen(),
    ChatScreen(),
  ];
}
