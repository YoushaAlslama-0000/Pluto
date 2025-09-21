// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_text_filed.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_password_bars.dart';
import 'package:pluto_app/ui/views/signup_view/signup_binding.dart';
import 'package:pluto_app/ui/views/signup_view/signup_view.dart';
import 'login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
        child: ListView(
          children: [
            Obx(() {
              controller.x.value++;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: screenWidth(1), height: screenHeight(6)),
                  Center(
                    child: Text(
                      "LogIn",
                      style: TextStyle(
                        fontSize: screenWidth(13),
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth(1), height: screenHeight(30)),
                  Text(
                    "Enter your user information below to \n              login to your account",
                    style: TextStyle(
                      fontSize: screenWidth(28),
                      color: AppColors.whiteColor,
                    ),
                  ),
                  CustomTextField(
                    controller: controller.emailController,
                    hintText: 'Enter your email...',
                    title: 'Email',
                    obscureText: null,
                    onChanged: (value) {
                      controller.email.value = value;
                    },
                    prefexIcon: Icon(Icons.mail),
                    // focusNode: controller.emailFocusNode,
                    prefexIconColor: controller.isEmailFoucused.value
                        ? AppColors.yellowColor
                        : AppColors.whiteColor,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(width: screenWidth(1), height: screenHeight(60)),
                  CustomTextField(
                    controller: controller.passwordController,
                    hintText: 'Enter your password',
                    title: 'Password',
                    onChanged: (value) {
                      controller.cheackPassword(value);
                      controller.password.value = value;
                    },
                    obscureText: controller.isHidden.value,
                    suffixIcon: controller.isHidden.value
                        ? IconButton(
                            onPressed: () {
                              controller.isHidden.value =
                                  !controller.isHidden.value;
                            },
                            icon: Icon(Icons.visibility_off),
                          )
                        : IconButton(
                            onPressed: () {
                              controller.isHidden.value =
                                  !controller.isHidden.value;
                            },
                            icon: Icon(Icons.visibility),
                          ),
                    prefexIcon: controller.isHidden.value
                        ? IconButton(
                            onPressed: () {
                              controller.isHidden.value =
                                  !controller.isHidden.value;
                            },
                            icon: Icon(Icons.lock),
                          )
                        : IconButton(
                            onPressed: () {
                              controller.isHidden.value =
                                  !controller.isHidden.value;
                            },
                            icon: Icon(Icons.lock_open),
                          ),
                    prefexIconColor: controller.isPasswordFoucused.value
                        ? AppColors.yellowColor
                        : AppColors.whiteColor,
                    keyboardType: TextInputType.visiblePassword,
                  ),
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
                        text: '+8 Characters',
                        containerColor: controller.hasMinLength.value
                            ? Colors.green
                            : Color.fromARGB(158, 238, 69, 92),
                      ),
                    ],
                  ),
                  SizedBox(width: screenWidth(1), height: screenHeight(30)),
                  CustomButton(
                    onTap: () {
                      controller.validateForm();
                    },
                    buttonBorderColor: null,
                    buttonColor: AppColors.mainColor,
                    buttonText: 'LogIn',
                    textColor: null,
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account ? ",
                          style: TextStyle(color: AppColors.whiteColor),
                        ),
                        InkWell(
                          onTap: () {
                            Get.off(
                              SignUpView(),
                              binding: SignUpBinding(),
                              transition: Transition.fade,
                              duration: const Duration(milliseconds: 500),
                            );
                          },
                          child: Text(
                            "SignUp",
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
              );
            }),
          ],
        ),
      ),
    );
  }
}
