// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/data/repository/shared_prefrence_repository.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/views/main_view/main_binding.dart';
import 'package:pluto_app/ui/views/main_view/main_view.dart';
// import 'package:pluto_app/data/repositories/login_repository.dart'; // Import the repository

class SignUpController extends GetxController {
  final isLoading = false.obs;
  RxBool isHidden = true.obs;
  RxBool isUsernameFoucused = false.obs;
  RxBool isPasswordFoucused = false.obs;
  var isEmailFoucused = false.obs;
  final FocusNode usernameFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  var password = ''.obs;
  var username = ''.obs;
  var email = ''.obs;
  var hasUpperCase = false.obs;
  var hasLowerCase = false.obs;
  var hasNumber = false.obs;
  var hasMinLength = false.obs;

  var selectedAgeGroup = ''.obs;
  var selectedGender = ''.obs;

  final Rx<DateTime?> selectedBirthDate = Rx<DateTime?>(null);
  final RxString displayAgeText = 'Select your Birth Date'.obs;

  Future<void> selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate:
          selectedBirthDate.value ??
          DateTime(
            DateTime.now().year - 18,
            DateTime.now().month,
            DateTime.now().day,
          ),
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppColors.mainColor,
              onPrimary: AppColors.whiteColor,
              onSurface: AppColors.whiteColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: AppColors.mainColor),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null && pickedDate != selectedBirthDate.value) {
      selectedBirthDate.value = pickedDate;
      int age = _calculateAge(pickedDate);
      selectedAgeGroup.value = age.toString();
      displayAgeText.value = "$age years old";
    }
  }

  int _calculateAge(DateTime birthDate) {
    DateTime currentDate = DateTime.now();
    int age = currentDate.year - birthDate.year;
    if (currentDate.month < birthDate.month ||
        (currentDate.month == birthDate.month &&
            currentDate.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  bool validateUsername(String name) {
    if (name.trim().isEmpty) {
      Get.snackbar(
        "Invalid Username",
        "Username cannot be empty.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
      );
      return false;
    }
    return true;
  }

  bool validateEmail(String mail) {
    RegExp emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    if (!emailRegex.hasMatch(mail)) {
      Get.snackbar(
        "Invalid Email",
        "Please provide a valid email address.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
      );
      return false;
    }
    return true;
  }

  bool validatePassword(String pass) {
    RegExp passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[A-Za-z\d]{8,}$',
    );
    if (!passwordRegex.hasMatch(pass)) {
      Get.snackbar(
        "Invalid Password",
        "Password must meet all criteria.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
      );
      return false;
    }
    return true;
  }

  void checkPassword(String password) {
    hasUpperCase.value = password.contains(RegExp(r'[A-Z]'));
    hasLowerCase.value = password.contains(RegExp(r'[a-z]'));
    hasNumber.value = password.contains(RegExp(r'[0-9]'));
    hasMinLength.value = password.length >= 8;
  }

  Future<void> validateForm() async {
    if (isLoading.value) return;

    // Strict validation check before starting any process
    if (!validateUsername(usernameController.text)) return;
    if (!validateEmail(emailController.text)) return;
    if (!validatePassword(passwordController.text)) return;
    if (selectedAgeGroup.value.isEmpty) {
      Get.snackbar(
        "Missing Information",
        "Please select your birth date.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
      );
      return;
    }
    if (selectedGender.value.isEmpty) {
      Get.snackbar(
        "Missing Information",
        "Please select your gender.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
      );
      return;
    }

    try {
      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 2));

      SharedPrefrenceRepository().setUserData([
        usernameController.text,
        emailController.text,
        passwordController.text,
        selectedAgeGroup.value,
        selectedGender.value,
      ]);
      SharedPrefrenceRepository().setIsLogged(true);

      Get.snackbar(
        "Success",
        "Account created successfully!",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.greenColor,
        colorText: AppColors.whiteColor,
      );

      // Navigate after the snackbar has time to display
      await Future.delayed(const Duration(milliseconds: 1000));
      Get.offAll(
        () => MainView(),
        binding: MainBinding(),
        duration: Duration(milliseconds: 800),
        transition: Transition.fade,
      );
    } catch (e) {
      // Handle any errors from the API call
      Get.snackbar(
        "Registration Failed",
        "An unexpected error occurred. Please try again.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    usernameFocusNode.addListener(
      () => isUsernameFoucused.value = usernameFocusNode.hasFocus,
    );
    passwordFocusNode.addListener(
      () => isPasswordFoucused.value = passwordFocusNode.hasFocus,
    );
    emailFocusNode.addListener(
      () => isEmailFoucused.value = emailFocusNode.hasFocus,
    );
  }
}
