// ignore_for_file: unnecessary_overrides

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/data/repository/shared_prefrence_repository.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/views/intro_view/intro_view.dart';
import 'package:pluto_app/ui/views/main_view/main_binding.dart';
import 'package:pluto_app/ui/views/main_view/main_controller.dart';
import 'package:pluto_app/ui/views/main_view/main_view.dart';
import 'package:pluto_app/ui/views/signup_view/signup_binding.dart';
import 'package:pluto_app/ui/views/signup_view/signup_view.dart';
import 'package:pluto_app/ui/views/splash-view/no_connection_view.dart';
import 'package:pluto_app/ui/views/splash-view/splash_view.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class SplashController extends GetxController
    with SingleGetTickerProviderMixin {
  final fullTextParts = ["Pluto", "Games"];
  final textPartsOpacity = [0.0.obs, 0.0.obs];
  final iconPositionY = (-200.0).obs;
  final iconScale = 0.5.obs;
  final animationDuration = const Duration(seconds: 1);
  late final AnimationController iconAnimationController = AnimationController(
    vsync: this,
    duration: animationDuration,
  );
  late final Animation<double> iconPositionAnimation;
  late final Animation<double> iconScaleAnimation =
      Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(
          parent: iconAnimationController,
          curve: Curves.easeInOut,
        ),
      )..addListener(() {
        iconScale.value = iconScaleAnimation.value;
      });
  final showText = false.obs;
  final isBeamVisible = false.obs;
  final beamWidth = 0.0.obs;
  final beamColor = Colors.orangeAccent.withOpacity(0.0).obs;
  late final AnimationController beamAnimationController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
  );
  late final Animation<double> beamWidthAnimation;
  late final Animation<Color?> beamColorAnimation =
      ColorTween(
          begin: Colors.orangeAccent.withOpacity(0.0),
          end: Colors.orangeAccent.withOpacity(0.8),
        ).animate(
          CurvedAnimation(
            parent: beamAnimationController,
            curve: Curves.linear,
          ),
        )
        ..addListener(() {
          // Check if beamColorAnimation.value is not null before assigning
          if (beamColorAnimation.value != null) {
            beamColor.value = beamColorAnimation.value!;
          }
        })
        ..addStatusListener((status) {
          if (status == AnimationStatus.completed) {
            Future.delayed(const Duration(milliseconds: 500), () {
              beamAnimationController.reverse();
            });
          } else if (status == AnimationStatus.dismissed) {
            Future.delayed(const Duration(seconds: 1), () {
              Get.to(MainView(), binding: MainBinding());
            });
          }
        });
  final progressBarWidth = 0.0.obs;
  late final AnimationController progressBarAnimationController =
      AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 2000),
      );
  late final Animation<double> progressBarWidthAnimation;
  late final AnimationController gradientAnimationController =
      AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 2000),
      );
  late final Animation<Color?> gradientColor1Animation =
      ColorTween(
        begin: AppColors.blackColor,
        end: AppColors.blackColor,
      ).animate(gradientAnimationController)..addListener(() {
        update();
      });
  late final Animation<Color?> gradientColor2Animation =
      ColorTween(
        begin: AppColors.blackColor,
        end: AppColors.blackColor,
      ).animate(gradientAnimationController)..addListener(() {
        update();
      });
  late final Animation<Color?> gradientColor3Animation =
      ColorTween(
        begin: const Color.fromARGB(255, 114, 0, 20),
        end: AppColors.blackColor,
      ).animate(gradientAnimationController)..addListener(() {
        update();
      });
  late final Animation<Color?> gradientColor4Animation =
      ColorTween(
        begin: const Color.fromARGB(202, 211, 13, 50),
        end: AppColors.blackColor,
      ).animate(gradientAnimationController)..addListener(() {
        update();
      });
  late final Animation<Color?> gradientColor5Animation =
      ColorTween(
        begin: const Color.fromARGB(255, 114, 0, 20),
        end: AppColors.blackColor,
      ).animate(gradientAnimationController)..addListener(() {
        update();
      });
  late final Animation<Color?> gradientColor6Animation =
      ColorTween(
        begin: AppColors.blackColor,
        end: AppColors.blackColor,
      ).animate(gradientAnimationController)..addListener(() {
        update();
      });
  late final Animation<Color?> gradientColor7Animation =
      ColorTween(
        begin: AppColors.blackColor,
        end: AppColors.blackColor,
      ).animate(gradientAnimationController)..addListener(() {
        update();
      });
  late final AnimationController neonAnimationController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  );
  late final Animation<double> neonBlurRadiusAnimation =
      Tween<double>(begin: 10.0, end: 20.0).animate(
          CurvedAnimation(
            parent: neonAnimationController,
            curve: Curves.easeInOut,
          ),
        )
        ..addListener(() {
          update();
        })
        ..addStatusListener((status) {
          if (status == AnimationStatus.completed) {
            neonAnimationController.reverse();
          } else if (status == AnimationStatus.dismissed) {
            neonAnimationController.forward();
          }
        });

  late final Animation<double> neonSpreadRadiusAnimation =
      Tween<double>(begin: 1.0, end: 3.0).animate(
        CurvedAnimation(
          parent: neonAnimationController,
          curve: Curves.easeInOut,
        ),
      );

  final AudioPlayer audioPlayer = AudioPlayer();
  final String beamSoundPath = 'songs/splash.mp3';

  void cheakDirection() {
    if (SharedPrefrenceRepository().getFirstLunch() &&
        !SharedPrefrenceRepository().getIsLoged()) {
      Get.to(
        IntroView(),
        transition: Transition.fade,
        duration: const Duration(milliseconds: 500),
      );
    } else if (!SharedPrefrenceRepository().getIsLoged()) {
      Get.to(
        const SignUpView(),
        binding: SignUpBinding(),
        transition: Transition.fade,
        duration: const Duration(milliseconds: 800),
      );
    } else {
      Get.off(
        MainView(),
        binding: MainBinding(),
        transition: Transition.fade,
        duration: const Duration(milliseconds: 1000),
      );
    }
  }

  // void _checkInternetConnection() async {
  //   var connectivityResult = await Connectivity().checkConnectivity();
  //   if (connectivityResult == ConnectivityResult.mobile ||
  //       connectivityResult == ConnectivityResult.other ||
  //       connectivityResult == ConnectivityResult.bluetooth ||
  //       connectivityResult == ConnectivityResult.ethernet ||
  //       connectivityResult == ConnectivityResult.vpn ||
  //       connectivityResult == ConnectivityResult.wifi) {
  //     cheakDirection();
  //   } else {
  //     Get.delete<SplashController>();
  //     Get.off(
  //       NoConnectionView(),
  //       transition: Transition.fade,
  //       duration: const Duration(milliseconds: 500),
  //     );
  //   }
  // }

  // void retryInternetCheck() async {
  //   var connectivityResult = await Connectivity().checkConnectivity();
  //   if (connectivityResult == ConnectivityResult.mobile ||
  //       connectivityResult == ConnectivityResult.other ||
  //       connectivityResult == ConnectivityResult.bluetooth ||
  //       connectivityResult == ConnectivityResult.ethernet ||
  //       connectivityResult == ConnectivityResult.vpn ||
  //       connectivityResult == ConnectivityResult.wifi) {
  //     Get.delete<SplashController>();
  //     Get.delete<MainController>();
  //     Get.put(SplashController());
  //     Get.offAll(
  //       () => SplashView(),
  //       transition: Transition.fade,
  //       duration: const Duration(milliseconds: 500),
  //     );
  //   } else {
  //     Get.snackbar(
  //       "No Internet",
  //       "Please check your connection and try again.",
  //       snackPosition: SnackPosition.TOP,
  //       backgroundColor: AppColors.mainColor,
  //       colorText: AppColors.whiteColor,
  //     );
  //   }
  // }

  @override
  void onInit() async {
    super.onInit();

    Future.delayed(const Duration(seconds: 8), cheakDirection);
    try {
      await audioPlayer.setSourceAsset(beamSoundPath);
      print("Beam sound loaded successfully from: $beamSoundPath");
    } catch (e) {
      print("Error loading beam sound: $e");
    }

    final centerPosition = Get.height / 400;
    iconPositionAnimation =
        Tween<double>(begin: -200.0, end: centerPosition).animate(
          CurvedAnimation(
            parent: iconAnimationController,
            curve: Curves.easeInOut,
          ),
        )..addListener(() {
          iconPositionY.value = iconPositionAnimation.value;
        });

    progressBarWidthAnimation =
        Tween<double>(begin: 0.0, end: screenWidth(1.4)).animate(
          CurvedAnimation(
            parent: progressBarAnimationController,
            curve: Curves.easeInOut,
          ),
        )..addListener(() {
          progressBarWidth.value = progressBarWidthAnimation.value;
        });

    beamWidthAnimation =
        Tween<double>(begin: 0.0, end: Get.width * 0.8).animate(
          CurvedAnimation(
            parent: beamAnimationController,
            curve: Curves.easeInOut,
          ),
        )..addListener(() {
          beamWidth.value = beamWidthAnimation.value;
        });

    iconAnimationController.forward().then((_) async {
      await Future.delayed(const Duration(milliseconds: 500));
      textPartsOpacity[0].value = 1.0;
      await Future.delayed(const Duration(milliseconds: 500));
      textPartsOpacity[1].value = 1.0;
      await Future.delayed(const Duration(milliseconds: 1500));
      _startBeamAnimation();
      progressBarAnimationController.forward();
      gradientAnimationController.forward();
      neonAnimationController.forward();
    });
  }

  void _startBeamAnimation() async {
    isBeamVisible.value = true;
    try {
      await audioPlayer.play(AssetSource(beamSoundPath));
      print("Beam sound played");
    } catch (e) {
      print("Error playing beam sound: $e");
    }
    beamAnimationController.forward();
  }

  @override
  void onClose() {
    audioPlayer.dispose();
    iconAnimationController.dispose();
    beamAnimationController.dispose();
    progressBarAnimationController.dispose();
    gradientAnimationController.dispose();
    neonAnimationController.dispose();
    super.onClose();
  }
}
