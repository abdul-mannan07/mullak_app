import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController buildingCodeController = TextEditingController();
  TextEditingController buildingNameController = TextEditingController();
  // Observable variable for language
  var isEnglish = true.obs;

  // Method to switch language
  void switchToEnglish() => isEnglish.value = true;
  void switchToArabic() => isEnglish.value = false;
  //final _uuid = const Uuid();

  /// Create account
  Future<void> createAccount() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String buildingCode = buildingCodeController.text.trim();
    String buildingName = buildingNameController.text.trim();

    // 1. Validation
    if (email.isEmpty ||
        password.isEmpty ||
        buildingCode.isEmpty ||
        buildingName.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter Above Details.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
      return;
    }

    // // 2. Open Hive box
    // final box = await HiveServices.openBox<UserModel>('users');

    // 4️⃣ Check for duplicate email
    // final isDuplicate = box.values.any((user) => user.email == email);
    // if (isDuplicate) {
    //   Get.snackbar(
    //     "Error",
    //     "An account with this email already exists.",
    //     snackPosition: SnackPosition.BOTTOM,
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //   );
    //   return; // Stay on signup screen
    // }

    // // 5️⃣ Generate UUID and create user model
    // final userId = _uuid.v4();
    // final user = UserModel(
    //   id: userId,
    //   name: name,
    //   email: email,
    //   phoneNumber: phone,
    //   country: country,
    //   password: password,
    // );

    // // 6️⃣ Save user to Hive
    // await box.put(userId, user);

    // // 7️⃣ Save UUID to SharedPreferences
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.setString('current_user_id', userId);
    // // ✅ Save login state
    // await prefs.setBool('isLoggedIn', true);

    // 8️⃣ Success notification
    Get.snackbar(
      "Success",
      "Account created successfully!",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    // 9️⃣ Navigate to dashboard
   // Get.offNamed(AppRoutes.dashBoard); // or use AppRoutes.dashBoard
  }

  /// Dispose controllers
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    buildingCodeController.dispose();
    buildingNameController.dispose();
    super.onClose();
  }
}
