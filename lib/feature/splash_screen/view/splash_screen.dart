import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mullak_app/core/Const/app_colors.dart';
import 'package:mullak_app/core/const/app_images.dart';
import 'package:mullak_app/feature/splash_screen/controller/splash_screen_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBg,
      body: Center(child: Image.asset(AppImages.logo, height: 337, width: 337)),
    );
  }
}
