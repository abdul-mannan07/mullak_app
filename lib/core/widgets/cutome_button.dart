import 'package:flutter/material.dart';
import 'package:mullak_app/core/theme/app_theme.dart';

class CustomElevatedButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  //final bool isEnabled;

  const CustomElevatedButton({
    super.key,
    required this.label,
    required this.onPressed,
    //this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          gradient: AppTheme.buttonGradient,
          boxShadow: AppTheme.buttonShadow,
          borderRadius: BorderRadius.circular(50),
        ),
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed, // disables button if false
          style: ElevatedButton.styleFrom(
            backgroundColor:
                Colors.transparent, // Make button background transparent
            shadowColor: Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontFamily: 'poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
