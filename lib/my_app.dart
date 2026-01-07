import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mullak_app/core/app_routes/app_pages.dart';
import 'package:mullak_app/core/app_routes/app_routes.dart';
import 'package:mullak_app/core/const/app_strings.dart';
import 'package:mullak_app/core/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  //final String? initialRoute;

  const MyApp({
    super.key,
    //this.initialRoute
  });

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splashScreen,
      getPages: AppPages.routes,
    );
  }
}
