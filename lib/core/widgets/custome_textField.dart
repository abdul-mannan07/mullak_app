import 'package:flutter/material.dart';
import 'package:mullak_app/core/const/app_colors.dart';

class CustomTextfield extends StatelessWidget {
  final String lableText;
  final String hintText;
  final String imgPath;
  final TextEditingController controller;
  final bool isPassword;
  // final bool readOnly;
  final VoidCallback? onTap;
  final TextInputType? keyboardType; // new

  const CustomTextfield({
    super.key,
    required this.lableText,
    required this.imgPath,
    required this.hintText,
    required this.controller,
    required this.isPassword,
    // this.readOnly = false,
    this.onTap,
    this.keyboardType, // optional
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 16, right: 16),
      child: Column(
        //  mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lableText,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400, // CSS 500
              fontStyle: FontStyle.normal, // Flutter only has normal or italic
              fontSize: 16.0,
              color: AppColors.signInText,
            ),
          ),
          SizedBox(height: 5),
          SizedBox(
            height: 60,
            child: TextFormField(
              controller: controller,
              maxLines: 1,
              obscureText: isPassword,
              //  readOnly: readOnly,
              onTap: onTap,
              keyboardType:
                  keyboardType ?? // use provided type
                  (isPassword
                      ? TextInputType.visiblePassword
                      : TextInputType.emailAddress),
              decoration: InputDecoration(
                filled: true, // REQUIRED
                fillColor: AppColors.lightBg, // your background color

                prefixIconConstraints: const BoxConstraints(
                  minHeight: 30,
                  minWidth: 50,
                ),
                prefixIcon: SizedBox(
                  width: 35,
                  height: 35,
                  child: Center(
                    child: Image.asset(imgPath, height: 22, width: 22),
                  ),
                ),
                // contentPadding: const EdgeInsets.symmetric(
                //   vertical: 20,
                //   horizontal: 16,
                // ),
                hintText: hintText,
                hintStyle: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(81),
                  borderSide: const BorderSide(
                    width: 1,
                    color: AppColors.lightBg,
                  ),
                ),
                // WHEN NOT FOCUSED (THIS FIXES GREY BORDER)
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(81),
                  borderSide: const BorderSide(
                    color: AppColors.lightBg,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(81),
                  borderSide: const BorderSide(
                    width: 1,
                    color: AppColors.lightBg,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
