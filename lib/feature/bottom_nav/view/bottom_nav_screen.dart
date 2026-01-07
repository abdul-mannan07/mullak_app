import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mullak_app/core/const/app_colors.dart';
import 'package:mullak_app/core/widgets/custome_icon_img.dart';
import 'package:mullak_app/feature/bottom_nav/controller/bottom_nav_controller.dart';

class BottomNavScreen extends StatelessWidget {
  BottomNavScreen({super.key});
  final BottomNavController controller = Get.find<BottomNavController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // allows gradient to extend behind bottom nav

      body: Obx(
        () => SafeArea(
          child: controller.tabScreens[controller.currentIndex.value],
        ),
      ),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(),
          child: AnimatedBottomNavigationBar.builder(
            gapLocation: GapLocation.none, // remove default FAB gap

            onTap: controller.changeTab,
            itemCount: controller.iconList.length,
            activeIndex: controller.currentIndex.value,

            tabBuilder: (int index, bool isActive) {
              // final bgColor = isActive
              //     ? AppColors.buttonBg1
              //     : Colors.transparent;
              // final iconColor = isActive
              //     ? Colors.transparent
              //     : AppColors.darkBg;
              final iconPath = isActive
                  ? controller.selectedIconList[index]
                  : controller.iconList[index];
              // Set size based on whether the tab is active
              final double iconSize = isActive ? 42.0 : 24.0;
              return Center(
                // optional spacing between icons
                child: Container(
                  width: 42,
                  height: 42,
                  padding: EdgeInsets.all(
                    isActive ? 0 : 8,
                  ), // no padding if selected
                  // inner padding for the icon
                  decoration: BoxDecoration(
                    // color: bgColor,
                    borderRadius: BorderRadius.circular(11.71),
                  ),
                  child: CustomIconImg(
                    path: iconPath,
                    height: iconSize,
                    width: iconSize,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
