// ignore_for_file: prefer_const_constructors

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_game_rate.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_loading_widget.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_text.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/game_view/game_view.dart';
import 'package:pluto_app/ui/views/game_view/game_binding.dart';
import 'package:pluto_app/ui/views/main_view/home_view/home_controller.dart';

class CorsalSlider extends StatefulWidget {
  const CorsalSlider({super.key});

  @override
  State<CorsalSlider> createState() => _CorsalSliderState();
}

class _CorsalSliderState extends State<CorsalSlider> {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        width: screenWidth(1),
        height: screenWidth(1.3),
        child: controller.isLoading.value || controller.allGames.isEmpty
            ? CustomShimer(width: screenWidth(1), height: screenWidth(1.3))
            : CarouselSlider.builder(
                itemCount: 4,
                itemBuilder:
                    (BuildContext context, int itemIndex, int pageViewIndex) =>
                        InkWell(
                          onTap: () {
                            Get.to(
                              () => const GameView(),
                              transition: Transition.fade,
                              duration: Duration(milliseconds: 500),
                              arguments: controller.allGames[itemIndex].id!,
                              binding: GameViewBinding(),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: screenWidth(1),
                              height: screenWidth(10),
                              decoration: BoxDecoration(
                                color: AppColors.blackColor,
                                boxShadow: const [
                                  BoxShadow(
                                    color: AppColors.secondBlackColor,
                                    blurRadius: 8,
                                    spreadRadius: 0.7,
                                    blurStyle: BlurStyle.outer,
                                    offset: Offset(0, 0),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    width: screenWidth(1),
                                    height: screenWidth(2),
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: NetworkImage(
                                          controller
                                              .allGames[itemIndex]
                                              .thumbnail
                                              .toString(),
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                      color: AppColors.yellowColor,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(10),
                                        topRight: Radius.circular(10),
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CustomText(
                                              textColor: AppColors.whiteColor,
                                              text: controller
                                                  .allGames[itemIndex]
                                                  .title
                                                  .toString(),
                                              textWeight: FontWeight.bold,
                                              textSize: screenWidth(24),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                vertical: screenWidth(100),
                                              ),
                                              child: Text(
                                                controller
                                                    .allGames[itemIndex]
                                                    .genre
                                                    .toString(),
                                                style: TextStyle(
                                                  color: AppColors.greyColor,
                                                  fontSize: screenWidth(28),
                                                ),
                                              ),
                                            ),
                                            CustomRate(
                                              textSize: screenWidth(30),
                                              iconSize: screenWidth(30),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Spacer(),
                                      IconButton(
                                        onPressed: () {},
                                        icon: Icon(
                                          Icons.play_circle,
                                          color: AppColors.yellowColor,
                                          size: screenWidth(10),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                options: CarouselOptions(
                  height: screenWidth(1.1),
                  clipBehavior: Clip.hardEdge,
                  viewportFraction: 1,
                  autoPlayCurve: Curves.linear,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  aspectRatio: 1.0,
                  autoPlayInterval: Duration(seconds: 6),
                  autoPlayAnimationDuration: Duration(milliseconds: 2000),
                ),
              ),
      ),
    );
  }
}
