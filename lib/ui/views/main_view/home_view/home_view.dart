import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_first_game_card.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_game_rate.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_third_game_card.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_loading_widget.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_title.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/game_view/game_view.dart';
import 'package:pluto_app/ui/views/game_view/game_binding.dart';
import 'package:pluto_app/ui/views/game_view/game_controller.dart';
import 'package:pluto_app/ui/views/games_by_categorey_view/games_by_categorey_view.dart';
import 'package:pluto_app/ui/views/main_view/home_view/customs/custom_corsal_slider.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_see_all.dart';
import 'package:pluto_app/ui/views/main_view/home_view/customs/custom_floating_button.dart';
import 'package:pluto_app/ui/views/main_view/home_view/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      floatingActionButton: CustomFloatingButton(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CustomShimer(width: screenWidth(1), height: screenHeight(1)),
          );
        } else if (controller.errorMessage.value != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/pngs/no-internet.png',
                  width: screenWidth(1),
                  height: screenWidth(2),
                ),
                const SizedBox(height: 20),
                const Text(
                  "No Internet Connection",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.whiteColor,
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth(10)),
                  child: CustomButton(
                    buttonColor: AppColors.mainColor,
                    onTap: () {
                      controller.refreshData();
                    },
                    buttonText: 'Retry',
                  ),
                ),
              ],
            ),
          );
        } else if (controller.allGames.isEmpty &&
            controller.errorMessage.value == null) {
          return const Center(child: Text('لا توجد ألعاب متاحة.'));
        } else {
          return RefreshIndicator(
            backgroundColor: AppColors.blackColor,
            color: AppColors.mainColor,
            onRefresh: () => controller.refreshData(),
            child: ListView(
              children: [
                // Start first section :)
                //********************************//
                Obx(
                  () => SizedBox(
                    width: screenWidth(1),
                    height: screenWidth(1.3),
                    child: controller.isLoading.value
                        ? CustomShimer(
                            width: screenWidth(1),
                            height: screenWidth(1.3),
                          )
                        : const CorsalSlider(),
                  ),
                ),
                // End first section :(
                //********************************//

                // Start second section :)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth(50),
                    vertical: screenWidth(30),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomTitle(title: "Latest"),
                      InkWell(
                        onTap: () {
                          Get.to(
                            GamesByCategoreyView(
                              gameList: controller.sortGamesList(),
                              pageindex: 1,
                              titel: 'Latest',
                            ),
                            transition: Transition.fade,
                            duration: const Duration(milliseconds: 500),
                          );
                        },
                        child: const CustomSeeAll(
                          icon: Icons.arrow_forward_ios_outlined,
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(
                  () => SizedBox(
                    width: screenWidth(3),
                    height: screenWidth(
                      1.9,
                    ), // Use screenHeight for consistency
                    child:
                        controller.isLoading.value ||
                            controller.allGames.isEmpty
                        ? CustomShimer(
                            width: screenWidth(3),
                            height: screenWidth(1.9), // Use screenHeight
                          )
                        : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: controller.allGames.length,
                            itemBuilder: (BuildContext context, int index) {
                              return InkWell(
                                onTap: () {},
                                child: CustomFirstGameCard(
                                  index: index + Random().nextInt(200),
                                ),
                              );
                            },
                          ),
                  ),
                ),
                // End second section :(
                //********************************//

                // Start third section :)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth(50),
                    vertical: screenWidth(40),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomTitle(title: "Trending"),
                      InkWell(
                        splashColor: AppColors.transparentColor,
                        highlightColor: AppColors.transparentColor,
                        onTap: () {
                          Get.to(
                            const GamesByCategoreyView(
                              gameList: [],
                              pageindex: 1,
                              titel: 'Trending',
                            ),
                            transition: Transition.fade,
                            duration: const Duration(milliseconds: 500),
                          );
                        },
                        child: const CustomSeeAll(
                          icon: Icons.arrow_forward_ios_outlined,
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(
                  () => SizedBox(
                    width: screenWidth(3),
                    height: screenWidth(1.1), // Use screenHeight
                    child:
                        controller.isLoading.value ||
                            controller.allGames.isEmpty
                        ? CustomShimer(
                            width: screenWidth(3),
                            height: screenWidth(1.1), // Use screenHeight
                          )
                        : ListView.builder(
                            scrollDirection: Axis.vertical,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: 4,
                            itemBuilder: (BuildContext context, int index) {
                              return InkWell(
                                onTap: () {
                                  Get.delete<GameController>();
                                  Get.to(
                                    () => const GameView(),
                                    arguments:
                                        controller.allGames[index + 100].id!,
                                    binding: GameViewBinding(),
                                    transition: Transition.fade,
                                    duration: const Duration(milliseconds: 500),
                                  );
                                },
                                child: CustomThirdGameCard(
                                  index: index + 100,
                                  cat: controller.allGames[index + 100].genre
                                      .toString(),
                                  imageLink: controller
                                      .allGames[index + 100]
                                      .thumbnail
                                      .toString(),
                                  title: controller.allGames[index + 100].title
                                      .toString(),
                                ),
                              );
                            },
                          ),
                  ),
                ),
                // End third section :(
                //********************************//

                // Start fourth section :)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth(50),
                    vertical: screenWidth(50),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomTitle(title: "Top charts"),
                      InkWell(
                        splashColor: AppColors.transparentColor,
                        highlightColor: AppColors.transparentColor,
                        onTap: () {
                          Get.to(
                            const GamesByCategoreyView(
                              gameList: [],
                              pageindex: 1,
                              titel: 'Top charts',
                            ),
                            transition: Transition.fade,
                            duration: const Duration(milliseconds: 500),
                          );
                        },
                        child: const CustomSeeAll(
                          icon: Icons.arrow_forward_ios_outlined,
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(
                  () => SizedBox(
                    width: screenWidth(1),
                    height: screenWidth(1.9), // Use screenHeight
                    child: controller.isLoading.value
                        ? CustomShimer(
                            width: screenWidth(1),
                            height: screenWidth(1.9), // Use screenHeight
                          )
                        : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: controller.allGames.length,
                            itemBuilder: (BuildContext context, int index) {
                              return CustomFirstGameCard(index: index);
                            },
                          ),
                  ),
                ),
                // End fourth section :(
                //********************************//

                // Start "Recommended For You" section
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    start: screenWidth(30),
                    top: screenWidth(50), // Add top padding
                    bottom: screenWidth(30),
                  ),
                  child: const CustomTitle(title: "Recommended For You"),
                ),
                Obx(() {
                  if (controller.recommendedGames.isEmpty) {
                    return CustomShimer(
                      height: screenHeight(0.6),
                      width: screenWidth(1),
                    );
                  } else {
                    return SizedBox(
                      height: screenHeight(2.8),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.recommendedGames.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: InkWell(
                              splashColor: AppColors.transparentColor,
                              highlightColor: AppColors.transparentColor,
                              onTap: () {
                                Get.to(
                                  () => const GameView(),
                                  arguments:
                                      controller.recommendedGames[index].id,
                                  binding: GameViewBinding(),
                                  transition: Transition.fade,
                                  duration: const Duration(milliseconds: 500),
                                );
                              },
                              child: SizedBox(
                                width: screenWidth(1.2),
                                height: screenHeight(1),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: screenWidth(1.2),
                                      height: screenWidth(2.2),
                                      decoration: BoxDecoration(
                                        color: AppColors.yellowColor,
                                        image: DecorationImage(
                                          image: NetworkImage(
                                            controller
                                                .recommendedGames[index]
                                                .thumbnail
                                                .toString(),
                                          ),
                                          fit: BoxFit.fitWidth,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: screenWidth(30),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: screenWidth(8),
                                            height: screenWidth(8),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color: AppColors.mainColor,
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                  controller
                                                      .recommendedGames[index]
                                                      .thumbnail
                                                      .toString(),
                                                ),
                                                fit: BoxFit.fitHeight,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: screenWidth(30)),
                                          SizedBox(
                                            width: screenWidth(2.5),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  controller
                                                      .recommendedGames[index]
                                                      .title
                                                      .toString(),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    color: AppColors.whiteColor,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    wordSpacing: 4,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: screenWidth(27),
                                                  ),
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      controller
                                                          .recommendedGames[index]
                                                          .genre
                                                          .toString(),
                                                      style: TextStyle(
                                                        color:
                                                            AppColors.greyColor,
                                                        fontSize: screenWidth(
                                                          30,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: screenWidth(80),
                                                    ),
                                                    CustomRate(
                                                      textSize: screenWidth(30),
                                                      iconSize: screenWidth(30),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          const Spacer(),
                                          CustomButton(
                                            buttonText: "Download",
                                            buttonColor: AppColors.mainColor,
                                            buttonWidth: screenWidth(5),
                                            buttonHieght: screenWidth(13),
                                            fontSize: screenWidth(26),
                                            onTap: () {
                                              Get.to(
                                                () => const GameView(),
                                                arguments: controller
                                                    .allGames[index]
                                                    .id!,
                                                binding: GameViewBinding(),
                                                transition: Transition.fade,
                                                duration: const Duration(
                                                  milliseconds: 500,
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                }), // End "Recommended For You" section
              ],
            ),
          );
        }
      }),
    );
  }
}
