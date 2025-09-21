
// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_text_filed.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_title.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/login_view/login_binding.dart';
import 'package:pluto_app/ui/views/login_view/login_view.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_password_bars.dart';
import 'package:pluto_app/ui/views/signup_view/signup_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(SignUpController());

    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
        child: ListView(
          children: [
            Obx(
              () => Column(
                children: [
                  SizedBox(width: screenWidth(1), height: screenHeight(10)),
                  Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: screenWidth(13),
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: screenHeight(40)),
                  Text(
                    "Enter your information to create an account",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: screenWidth(28),
                      color: AppColors.whiteColor,
                    ),
                  ),
                  SizedBox(height: screenHeight(30)),
                  CustomTextField(
                    obscureText: null,
                    controller: controller.usernameController,
                    hintText: 'Enter your name...',
                    onChanged: (value) => controller.username.value = value,
                    title: 'Name',
                    prefexIcon: const Icon(Icons.person),
                    focusNode: controller.usernameFocusNode,
                    prefexIconColor: controller.isUsernameFoucused.value
                        ? AppColors.mainColor
                        : AppColors.whiteColor,
                    keyboardType: TextInputType.name,
                  ),
                  CustomTextField(
                    obscureText: null,
                    onChanged: (value) => controller.email.value = value,
                    controller: controller.emailController,
                    hintText: 'Enter your email...',
                    title: 'Email',
                    prefexIcon: Icon(Icons.mail),
                    focusNode: controller.emailFocusNode,
                    prefexIconColor: controller.isEmailFoucused.value
                        ? AppColors.mainColor
                        : AppColors.whiteColor,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  CustomTextField(
                    controller: controller.passwordController,
                    hintText: 'Enter your password',
                    title: 'Password',
                    keyboardType: TextInputType.visiblePassword,
                    onChanged: (value) {
                      controller.password.value = value;
                      controller.checkPassword(value);
                    },
                    obscureText: controller.isHidden.value,
                    suffixIcon: IconButton(
                      onPressed: () => controller.isHidden.value =
                          !controller.isHidden.value,
                      icon: Icon(
                        controller.isHidden.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                    prefexIcon: Icon(Icons.lock),
                    focusNode: controller.passwordFocusNode,
                    prefexIconColor: controller.isPasswordFoucused.value
                        ? AppColors.mainColor
                        : AppColors.whiteColor,
                  ),
                  SizedBox(height: screenWidth(10)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomSection(
                        text: 'Uppercase',
                        containerColor: controller.hasUpperCase.value
                            ? Colors.green
                            : Color.fromARGB(158, 238, 69, 92),
                      ),
                      CustomSection(
                        text: 'Numbers',
                        containerColor: controller.hasNumber.value
                            ? Colors.green
                            : Color.fromARGB(158, 238, 69, 92),
                      ),
                      CustomSection(
                        text: 'Lowercase',
                        containerColor: controller.hasLowerCase.value
                            ? Colors.green
                            : Color.fromARGB(158, 238, 69, 92),
                      ),
                      CustomSection(
                        text: '+8 Chars',
                        containerColor: controller.hasMinLength.value
                            ? Colors.green
                            : Color.fromARGB(158, 238, 69, 92),
                      ),
                    ],
                  ),
                  const CustomTitle(title: "Birth Date"),
                  GestureDetector(
                    onTap: () => controller.selectDate(context),
                    child: Container(
                      height: 58,
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      decoration: BoxDecoration(
                        color: AppColors.secondBlackColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.calendar_month_outlined,
                            color: AppColors.mainColor,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            controller.displayAgeText.value,
                            style: TextStyle(
                              color: controller.selectedBirthDate.value == null
                                  ? Colors.grey[400]
                                  : AppColors.whiteColor,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const CustomTitle(title: "Gender"),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            'Male',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: 'Male',
                          groupValue: controller.selectedGender.value,
                          onChanged: (value) =>
                              controller.selectedGender.value = value!,
                          activeColor: AppColors.mainColor,
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            'Female',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: 'Female',
                          groupValue: controller.selectedGender.value,
                          onChanged: (value) =>
                              controller.selectedGender.value = value!,
                          activeColor: AppColors.mainColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight(10)),
                  // --- Conditional button or loader ---
                  Obx(
                    () => controller.isLoading.value
                        ? CircularProgressIndicator(color: AppColors.mainColor)
                        : CustomButton(
                            onTap: () {
                              controller.validateForm();
                            },
                            buttonBorderColor: null,
                            buttonColor: AppColors.mainColor,
                            buttonText: 'Sign Up',
                            textColor: null,
                          ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account? ",
                          style: TextStyle(color: AppColors.whiteColor),
                        ),
                        InkWell(
                          onTap: () => Get.off(
                            () => LoginView(),
                            binding: LoginBinding(),
                            duration: Duration(milliseconds: 500),
                            transition: Transition.fade,
                          ),
                          child: Text(
                            "Log In",
                            style: TextStyle(
                              color: AppColors.mainColor,
                              fontSize: screenWidth(22),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
