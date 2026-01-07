import 'package:flutter/material.dart';
import '../Const/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.lightBg,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.darkBg,
    );
  }

  // Custom gradient for buttons
  static LinearGradient get buttonGradient {
    return const LinearGradient(
      colors: [AppColors.buttonBg1, AppColors.buttonBg2],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
  }

  // Box shadow for buttons
  static List<BoxShadow> get buttonShadow {
    return const [
      BoxShadow(
        color: Color(0xA6445335),
        offset: Offset(0, 2),
        blurRadius: 7,
        spreadRadius: -1,
      ),
    ];
  }


 
}
