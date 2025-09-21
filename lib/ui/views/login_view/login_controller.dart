import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/views/main_view/main_binding.dart';
import 'package:pluto_app/ui/views/main_view/main_view.dart';

class LoginController extends GetxController {
  RxBool isHidden = true.obs;
  RxBool isUsernameFoucused = false.obs;
  RxBool isPasswordFoucused = false.obs;
  RxInt x = 0.obs;
  var isEmailFoucused = false.obs;
  final FocusNode usernameFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  var password = ''.obs;
  var hasUpperCase = false.obs;
  var hasLowerCase = false.obs;
  var hasNumber = false.obs;
  var hasMinLength = false.obs;

  var email = ''.obs;
  void cheackPassword(String value) {
    password.value = value;
    hasUpperCase.value = value.contains(RegExp(r'[A-Z]'));
    hasLowerCase.value = value.contains(RegExp(r'[a-z]'));
    hasNumber.value = value.contains(RegExp(r'[0-9]'));
    hasMinLength.value = value.length >= 8;
  }

  bool get allConstraintsMet =>
      hasUpperCase.value &&
      hasLowerCase.value &&
      hasNumber.value &&
      hasMinLength.value;
  bool validateEmail(String email) {
    // Regex for valid email format
    RegExp emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    if (!emailRegex.hasMatch(email)) {
      Get.snackbar(
        "Invalid Email",
        "Please provide a valid email address.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
        animationDuration: const Duration(seconds: 1),
      );
      return false;
    }
    return true;
  }

  bool validatePassword(String password) {
    // Regex for at least one lowercase letter, one uppercase letter, one number, and minimum length of 8
    RegExp passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[A-Za-z\d]{8,}$',
    );
    if (!passwordRegex.hasMatch(password)) {
      Get.snackbar(
        "Invalid Password",
        "Password must contain at least one lowercase letter, one uppercase letter, one number, and be at least 8 characters long.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
      );
      return false;
    }
    return true;
  }

  void validateForm() {
    // Validate email
    if (!validateEmail(email.value)) {
      return;
    }
    // Validate password
    if (!validatePassword(password.value)) {
      return;
    }

    // If all validations pass
    Get.snackbar(
      "Success",
      "LogIn form is valid!",
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.mainColor,
      colorText: AppColors.whiteColor,
      animationDuration: Duration(seconds: 1),
    );
    Get.to(
      MainView(),
      binding: MainBinding(),
      duration: Duration(milliseconds: 500),
      transition: Transition.fade,
    ); // Navigate to Main View
  }

  @override
  void onInit() {
    super.onInit();

    passwordFocusNode.addListener(() {
      isPasswordFoucused.value = passwordFocusNode.hasFocus;
    });
    emailFocusNode.addListener(() {
      isEmailFoucused.value = emailFocusNode.hasFocus;
    });
  }
}
