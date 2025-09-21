import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_profile_constans.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_loading_widget.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/game_view/game_controller.dart';

class CustomAboutGame extends StatelessWidget {
  final GameController controller = Get.put(GameController(gameId: 0));
  CustomAboutGame({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: AppColors.secondBlackColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: controller.isLoading.value
            ? CustomShimer(width: screenWidth(1), height: screenWidth(5))
            : Padding(
                padding: const EdgeInsets.all(8.0),
                child: AnimatedCrossFade(
                  firstChild: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomInfo(
                            view:
                                controller
                                    .gameDetails
                                    .value!
                                    .minimumSystemRequirements!
                                    .memory ??
                                "Nan",
                            title: 'Memory',
                            widthNum: 4,
                          ),
                          CustomInfo(
                            view:
                                controller.gameDetails.value!.releaseDate ??
                                "Nan",
                            title: 'Released On',
                            widthNum: 4,
                          ),
                          CustomInfo(
                            view:
                                controller
                                    .gameDetails
                                    .value!
                                    .minimumSystemRequirements!
                                    .storage ??
                                "NaN",
                            title: 'Storage',
                            widthNum: 4,
                          ),
                        ],
                      ),
                    ],
                  ),
                  secondChild: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomInfo(
                            view:
                                controller
                                    .gameDetails
                                    .value!
                                    .minimumSystemRequirements!
                                    .memory ??
                                "Nan",
                            title: 'Memory',
                            widthNum: 4,
                            maxLines: 10,
                          ),
                          CustomInfo(
                            view:
                                controller.gameDetails.value!.releaseDate ??
                                "Nan",
                            maxLines: 10,
                            title: 'Released On',
                            widthNum: 4,
                          ),
                          CustomInfo(
                            view:
                                controller
                                    .gameDetails
                                    .value!
                                    .minimumSystemRequirements!
                                    .storage ??
                                "Nan",
                            title: 'Storage',
                            maxLines: 10,
                            widthNum: 4,
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: screenWidth(30),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomInfo(
                              view:
                                  controller.gameDetails.value!.developer ??
                                  "Nan",
                              title: 'Developed by',
                              maxLines: 10,
                              widthNum: 3.9,
                            ),
                            CustomInfo(
                              view:
                                  controller.gameDetails.value!.platform ??
                                  "Nan",
                              title: 'Platform',
                              widthNum: 4,
                              maxLines: 10,
                            ),
                            CustomInfo(
                              view:
                                  controller.gameDetails.value!.status ?? "Nan",
                              title: 'Status',
                              widthNum: 4,
                              maxLines: 10,
                            ),
                          ],
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomInfo(
                            view:
                                controller.gameDetails.value!.publisher ??
                                "Nan",
                            title: 'Publisher',
                            widthNum: 4,
                            maxLines: 10,
                          ),
                          CustomInfo(
                            view:
                                controller
                                    .gameDetails
                                    .value!
                                    .minimumSystemRequirements!
                                    .graphics ??
                                "Nan",
                            title: 'Graphics',
                            widthNum: 4,
                            maxLines: 10,
                          ),
                          CustomInfo(
                            view: controller.gameDetails.value!.genre ?? "Nan",
                            title: 'Genre',
                            widthNum: 4,
                            maxLines: 10,
                          ),
                        ],
                      ),
                    ],
                  ),
                  crossFadeState: controller.aboutGameExpanded.value
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 500),
                  reverseDuration: const Duration(milliseconds: 500),
                  // sizeCurve: Curves.easeIn,
                ),
              ),
      ),
    );
  }
}
