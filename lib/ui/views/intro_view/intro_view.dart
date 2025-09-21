// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/data/repository/shared_prefrence_repository.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_image_container.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/intro_view/intro_conroller.dart';
import 'package:pluto_app/ui/views/signup_view/signup_view.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class IntroView extends StatelessWidget {
  final IntroController controller = Get.put(IntroController());

  final List<Map<String, String>> _introData = [
    {
      "image": "assets/images/pngs/l2.png", // Replace with your image path
      "text":
          "We have prepared complete informations \n about latest games for you",
    },
    {
      "image": "assets/images/pngs/l1.png", // Replace with your image path
      "text": "Be the first one to play the latest \n & special games",
    },
    {
      "image": "assets/images/pngs/l3.png", // Replace with your image path
      "text": "Let's get started!",
    },
  ];

  IntroView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppColors.introGradiantColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SizedBox(
            width: screenHeight(1),
            height: screenHeight(1),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: screenWidth(4)),
                Text(
                  'Get Best Advice About \n   The Special Games',
                  style: TextStyle(
                    fontSize: screenWidth(16),
                    fontWeight: FontWeight.bold,
                    color: AppColors.greyColor,
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: controller.pageController,
                    itemCount: _introData.length,
                    onPageChanged: (value) {
                      controller.updatePage(value);
                      print(controller.currentPage.value);
                    },
                    itemBuilder: (context, index) {
                      return Container(
                        width: screenWidth(8),
                        height: screenWidth(8),
                        decoration: BoxDecoration(),
                        child: FadeTransition(
                          opacity: Tween(begin: 0.0, end: 1.0).animate(
                            CurvedAnimation(
                              parent: kAlwaysCompleteAnimation,
                              curve: Curves.easeIn,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth(10),
                              vertical: screenWidth(6),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(
                                  color: AppColors.blackColor,
                                  width: 3,
                                ),
                              ),
                              child: CustomImage(
                                isIntro: true,
                                imagLink: _introData[index]["image"]!,
                                containerHeight: screenWidth(2),
                                borderRadius: 20,
                                containerWidth: screenWidth(2),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Spacer(),
                Container(
                  width: screenWidth(1),
                  height: screenWidth(2.5),
                  decoration: const BoxDecoration(
                    color: AppColors.secondGreyColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Spacer(),
                        AnimatedOpacity(
                          opacity: 1.0,
                          duration: Duration(milliseconds: 500),
                          child: Obx(
                            () => Padding(
                              padding: EdgeInsetsDirectional.only(
                                bottom: screenWidth(20),
                              ),
                              child: Text(
                                _introData[controller
                                    .currentPage
                                    .value]["text"]!,
                                style: TextStyle(
                                  fontSize: 18,
                                  color: AppColors.whiteColor,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        Obx(
                          () =>
                              controller.currentPage.value ==
                                  _introData.length - 1
                              ? SlideTransition(
                                  position:
                                      Tween<Offset>(
                                        begin: Offset(0, 1), // Start off-screen
                                        end: Offset(0, 0), // End at the center
                                      ).animate(
                                        CurvedAnimation(
                                          parent: kAlwaysCompleteAnimation,
                                          curve: Curves.easeInOut,
                                        ),
                                      ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.only(
                                      bottom: screenWidth(30),
                                    ),
                                    child: CustomButton(
                                      buttonBorderColor:
                                          AppColors.transparentColor,
                                      buttonColor: AppColors.mainColor,
                                      buttonText: 'Get Started',
                                      onTap: () {
                                        SharedPrefrenceRepository()
                                            .setFirstLunch(false);
                                        Get.to(
                                          SignUpView(),
                                          transition: Transition.fade,
                                          duration: const Duration(
                                            milliseconds: 500,
                                          ),
                                        );
                                      },
                                      textColor: AppColors.whiteColor,
                                    ),
                                  ),
                                )
                              : Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth(40),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          SharedPrefrenceRepository()
                                              .setFirstLunch(false);
                                          Get.to(
                                            SignUpView(),
                                            transition: Transition.fade,
                                            duration: const Duration(
                                              milliseconds: 500,
                                            ),
                                          );
                                        },
                                        child: Text(
                                          "Skip",
                                          style: TextStyle(
                                            fontSize: screenWidth(24),
                                            color: AppColors.yellowColor,
                                          ),
                                        ),
                                      ),
                                      SmoothPageIndicator(
                                        controller: controller.pageController,
                                        count: 3,
                                        effect: JumpingDotEffect(
                                          verticalOffset: 10,
                                          activeDotColor: AppColors.mainColor,
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          controller.currentPage.value =
                                              controller.currentPage.value + 1;

                                          controller.pageController
                                              .animateToPage(
                                                controller.currentPage.value,
                                                duration: Duration(
                                                  milliseconds: 500,
                                                ),
                                                curve: Curves.linear,
                                              );
                                        },
                                        child: Icon(
                                          Icons.arrow_forward,
                                          color: AppColors.mainColor,
                                          size: screenWidth(10),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
