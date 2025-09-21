// ignore_for_file: must_be_immutable, prefer_const_literals_to_create_immutables

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/main_view/main_controller.dart';

import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';

class MainView extends GetView<MainController> {
  @override
  MainController controller = Get.put(MainController());

  MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (controller.cuurentIndex.value != 0) {
          controller.changePage(0);
          return false;
        } else {
          final result = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: AppColors.blackColor,
              surfaceTintColor: AppColors.overlayColor,
              shadowColor: AppColors.secondBlackColor,
              elevation: 3,
              title: const Text(
                "Confirm Exit",
                style: TextStyle(
                  color: AppColors.mainColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: const Text(
                "Are you sure about exit ?",
                style: TextStyle(color: AppColors.whiteColor),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Get.back(result: false);
                  },
                  child: const Text(
                    "No",
                    style: TextStyle(color: AppColors.yellowColor),
                  ),
                ),
                CustomButton(
                  buttonColor: AppColors.mainColor,
                  buttonText: 'Yes',
                  buttonWidth: screenWidth(10),
                  buttonHieght: screenWidth(10),
                  fontSize: screenWidth(26),
                  onTap: () {
                    exit(0);
                  },
                ),
              ],
            ),
          );
          return result ?? false;
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.blackColor,
        bottomNavigationBar: Obx(
          () => Container(
            width: screenWidth(1),
            height: screenWidth(5.2),
            decoration: const BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.greyColor,
                  blurRadius: 8,
                  spreadRadius: 1,
                  blurStyle: BlurStyle.outer,
                  offset: Offset(0, 3),
                ),
              ],
              color: AppColors.blackColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Theme(
              data: Theme.of(
                context,
              ).copyWith(splashColor: AppColors.blackColor),
              child: BottomNavigationBar(
                enableFeedback: true,
                useLegacyColorScheme: true,
                iconSize: screenWidth(15),
                elevation: 0,
                backgroundColor: AppColors.blackColor,
                currentIndex: controller.cuurentIndex.value,
                selectedItemColor: AppColors.mainColor,
                unselectedItemColor: AppColors.whiteColor,
                type: BottomNavigationBarType.shifting,
                onTap: (index) {
                  controller.changePage(index);
                },
                items: [
                  const BottomNavigationBarItem(
                    backgroundColor: AppColors.blackColor,
                    icon: Icon(Icons.home_outlined),
                    label: 'Home',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.favorite_border_outlined),
                    label: 'Favorite',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.search),
                    label: 'Search',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.person_2_outlined),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          ),
        ),
        body: Obx(
          () => AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(
                alwaysIncludeSemantics: true,
                opacity: animation,
                child: child,
              );
            },
            child: controller.currentView,
          ),
        ),
      ),
    );
  }
}
