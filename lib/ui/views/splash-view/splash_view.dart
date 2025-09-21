import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'splash_controller.dart';

class SplashView extends StatelessWidget {
  final SplashController splashController = Get.put(SplashController());

  SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(
      fontSize: 32.0,
      fontWeight: FontWeight.bold,
      color: AppColors.whiteColor,
    );

    return Scaffold(
      body: Obx(
        () => Stack(
          children: [
            SizedBox(
              width: screenWidth(1),
              height: screenHeight(1),
              child: Image.asset(
                "assets/images/pngs/pg7.jpg",
                fit: BoxFit.fitHeight,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    splashController.gradientColor1Animation.value ??
                        AppColors.blackColor,
                    splashController.gradientColor2Animation.value ??
                        AppColors.blackColor,
                    splashController.gradientColor3Animation.value ??
                        Color.fromARGB(255, 114, 0, 20),
                    splashController.gradientColor4Animation.value ??
                        Color.fromARGB(202, 211, 13, 50),
                    splashController.gradientColor5Animation.value ??
                        Color.fromARGB(255, 114, 0, 20),
                    splashController.gradientColor6Animation.value ??
                        Color.fromARGB(255, 0, 0, 0),
                    splashController.gradientColor7Animation.value ??
                        Color.fromARGB(255, 0, 0, 0),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: screenWidth(20)),
                  SizedBox(
                    width: screenWidth(8),
                    child: Transform.translate(
                      offset: Offset(-40, splashController.iconPositionY.value),
                      child: Transform.scale(
                        scale: splashController.iconScale.value,
                        child: Icon(
                          Icons.gamepad,
                          size: screenWidth(3),
                          color: AppColors.orangeColor,
                        ),
                      ),
                    ),
                  ),
                  AnimatedOpacity(
                    duration: const Duration(seconds: 1),
                    opacity: splashController.textPartsOpacity[0].value,
                    child: Text(
                      "${splashController.fullTextParts[0]} ",
                      style: textStyle,
                    ),
                  ),
                  AnimatedOpacity(
                    duration: const Duration(seconds: 1),
                    opacity: splashController.textPartsOpacity[1].value,
                    child: Text(
                      splashController.fullTextParts[1],
                      style: textStyle,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(top: screenWidth(4)),
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: splashController.progressBarWidth.value,
                  height: screenWidth(100),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.yellowColor,
                        blurRadius:
                            splashController.neonBlurRadiusAnimation.value,
                        spreadRadius:
                            splashController.neonSpreadRadiusAnimation.value,
                      ),
                    ],
                    color: AppColors.yellowColor,
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
