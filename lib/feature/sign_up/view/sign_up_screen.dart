import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mullak_app/core/app_routes/app_routes.dart';
import 'package:mullak_app/core/const/app_colors.dart';
import 'package:mullak_app/core/const/app_images.dart';
import 'package:mullak_app/core/widgets/Language_switch.dart';
import 'package:mullak_app/core/widgets/custome_textField.dart';
import 'package:mullak_app/core/widgets/cutome_button.dart';
import 'package:mullak_app/feature/sign_up/controller/sign_up_controller.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  final SignUpController controller = Get.find<SignUpController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBg,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.only(top: 15.0, right: 10),
                  child: Align(
                    alignment: AlignmentGeometry.topRight,
                    child: Obx(() {
                      return LanguageSwitch(
                        isEnglish: controller.isEnglish.value,
                        onEnglishTap: controller.switchToEnglish,
                        onArabicTap: controller.switchToArabic,
                      );
                    }),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  height: 104,
                  width: 226,
                  child: Image.asset(AppImages.loginlogo, fit: BoxFit.cover),
                ),
                Text(
                  'Register Now',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500, // CSS 500
                    fontStyle:
                        FontStyle.normal, // Flutter only has normal or italic
                    fontSize: 20.0,
                    color: AppColors.signInText,
                  ),
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  imgPath: AppImages.profile,
                  lableText: "Enter Your email",
                  keyboardType: TextInputType.emailAddress,
                  hintText: "abcd@example.com",
                  controller: controller.emailController,
                  isPassword: false,
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  imgPath: AppImages.buliding,
                  lableText: "Enter your building/compound code",
                  hintText: "Building/compound code",
                  controller: controller.buildingCodeController,
                  isPassword: true,
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  imgPath: AppImages.buliding,
                  lableText: "Building Name",
                  hintText: "Building Name",
                  controller: controller.buildingNameController,
                  isPassword: true,
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  imgPath: AppImages.profile,
                  lableText: "Enter Your Password",
                  hintText: "h_wlH49l*epew3kal@o7",
                  controller: controller.passwordController,
                  isPassword: true,
                ),
                SizedBox(height: 10),
                CustomElevatedButton(label: "Confirm", onPressed: () {}),
                SizedBox(height: 10),

                RichText(
                  text: TextSpan(
                    text: "Already have an account? ",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.offNamed(
                              AppRoutes.signInScreen,
                            ); // Navigator.pop(context);
                          },
                        text: "Login",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
