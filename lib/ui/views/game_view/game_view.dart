// pluto_app/ui/views/game_view/game_view.dart
import 'dart:math';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_image_container.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_game_rate.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_second_game_card.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_see_all.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_loading_widget.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_text.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_title.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/game_view/game_controller.dart';
// --- THIS IS THE MISSING IMPORT LINE ---
import 'package:pluto_app/ui/views/game_view/sections/comment_card.dart';
import 'package:pluto_app/ui/views/game_view/sections/comments_bottom_sheet.dart';
// ----------------------------------------
import 'package:pluto_app/ui/views/game_view/sections/custom_about_game_widget.dart';
import 'package:pluto_app/ui/views/game_view/sections/gallery_page.dart';
import 'package:rating_summary/rating_summary.dart';

class GameView extends StatelessWidget {
  const GameView({super.key});

  @override
  Widget build(BuildContext context) {
    final GameController controller = Get.find<GameController>();

    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          Get.delete<GameController>();
          return true;
        },
        child: Scaffold(
          backgroundColor: AppColors.blackColor,
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth(30)),
            child: Obx(() {
              if (controller.isLoading.value &&
                  controller.gameDetails.value == null) {
                return CustomShimer(
                  width: screenWidth(1),
                  height: screenHeight(1),
                );
              } else if (!controller.isLoading.value &&
                  controller.gameDetails.value == null) {
                return Placeholder(child: Text("No Internet"));
              } else {
                return ListView(
                  controller: controller.scrollController,
                  children: [
                    const _AppBarWidget(),
                    const _GameHeaderWidget(),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: screenWidth(20)),
                      child: CustomButton(
                        buttonColor: AppColors.mainColor,
                        buttonText: 'Download',
                        onTap: () => controller.launchGameUrl(
                          controller.gameDetails.value!.gameUrl ?? '',
                        ),
                      ),
                    ),
                    const CustomTitle(title: "Gallery"),
                    const _GameGalleryWidget(),
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CustomTitle(title: "Description"),
                    ),
                    const GameDescriptionWidget(),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth(50),
                        vertical: screenWidth(30),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const CustomTitle(title: "About Game"),
                          InkWell(
                            onTap: () => controller.aboutGameExpanded.value =
                                !controller.aboutGameExpanded.value,
                            child: const CustomSeeAll(
                              icon: Icons.arrow_forward_ios_outlined,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const GameAboutWidget(),
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CustomTitle(title: "Rate"),
                    ),
                    _GameRatingWidget(),

                    const _CommentsSection(),
                    const CustomTitle(title: 'Familiar Games'),
                    _SimilarGamesList(games: controller.familiarGames),
                    const CustomTitle(title: 'Other Games'),
                    _SimilarGamesList(games: controller.otherGames),
                  ],
                );
              }
            }),
          ),
        ),
      ),
    );
  }
}

class _CommentsSection extends GetView<GameController> {
  const _CommentsSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const CustomTitle(title: 'Comments'),
              TextButton(
                onPressed: () {
                  Get.bottomSheet(
                    const CommentsBottomSheet(),
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                  );
                },
                child: const CustomSeeAll(icon: Icons.arrow_forward_ios),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Obx(() {
            if (controller.dummyComments.isEmpty) {
              return const Center(
                child: Text(
                  'Be the first to comment!',
                  style: TextStyle(color: Colors.grey),
                ),
              );
            }
            return CarouselSlider.builder(
              itemCount: controller.dummyComments.length > 3
                  ? 3
                  : controller.dummyComments.length,
              itemBuilder: (context, index, realIndex) {
                // This will now work correctly because of the import.
                return CommentCard(
                  comment: controller.dummyComments[index],
                  isMini: true,
                );
              },
              options: CarouselOptions(
                height: screenWidth(3), // The height we fixed earlier
                viewportFraction: 1,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _SimilarGamesList extends StatelessWidget {
  final List<MainGameModel> games;
  const _SimilarGamesList({required this.games});

  @override
  Widget build(BuildContext context) {
    final GameController controller = Get.find();
    if (games.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: screenWidth(2.3),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: games.length,
        itemBuilder: (BuildContext context, int index) {
          final similarGame = games[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              splashColor: AppColors.transparentColor,
              highlightColor: AppColors.transparentColor,
              onTap: () {
                controller.scrollToTop();
                controller.fetchGameDetails(similarGame.id!);
              },
              child: CustomSecondGameCard(
                gameName: similarGame.title!,
                imageLink: similarGame.thumbnail!,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AppBarWidget extends GetView<GameController> {
  const _AppBarWidget();
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () {
            Get.back();
          },
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              bottom: screenWidth(20),
              top: screenWidth(20),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.mainColor,
              size: 30,
            ),
          ),
        ),
        Obx(() {
          return IconButton(
            onPressed: () {
              if (controller.isFavorite.value) {
                controller.removeGameFromFavorite(
                  controller.gameDetails.value!,
                );
                Get.snackbar(
                  "Done",
                  "${controller.gameDetails.value!.title} was  successfully removed from your favorites",
                  backgroundColor: AppColors.mainColor,
                  colorText: AppColors.whiteColor,
                );
              } else {
                controller.addGameToFavorite(controller.gameDetails.value!);
                Get.snackbar(
                  "Done",
                  "${controller.gameDetails.value!.title} was  successfully added to your favorites",
                  backgroundColor: AppColors.mainColor,
                  colorText: AppColors.whiteColor,
                );
              }
            },
            icon: Icon(
              controller.isFavorite.value
                  ? Icons.favorite
                  : Icons.favorite_border_outlined,
              color: AppColors.mainColor,
              size: screenWidth(12),
            ),
          );
        }),
      ],
    );
  }
}

class _GameHeaderWidget extends GetView<GameController> {
  const _GameHeaderWidget();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isLoading.value
          ? const CustomShimer(width: double.infinity, height: 160)
          : Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: screenWidth(30)),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: CustomImage(
                    borderRadius: 20,
                    containerHeight: screenWidth(5),
                    containerWidth: screenWidth(5),
                    imagLink: controller.gameDetails.value!.thumbnail,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          maxLines: 2,
                          textColor: AppColors.whiteColor,
                          text:
                              controller.gameDetails.value!.title ??
                              'game name',
                          textWeight: FontWeight.bold,
                          textSize: screenWidth(20),
                        ),
                        CustomText(
                          textColor: AppColors.greyColor,
                          text:
                              controller.gameDetails.value!.genre ??
                              'game categorey',
                        ),
                        CustomRate(
                          iconSize: screenWidth(24),
                          textSize: screenWidth(24),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _GameGalleryWidget extends GetView<GameController> {
  const _GameGalleryWidget();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        width: screenWidth(1),
        height: screenWidth(1.9),
        child: controller.isLoading.value
            ? const CustomShimer(width: double.infinity, height: 270)
            : ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.gameDetails.value!.screenshots!.length,
                physics: const AlwaysScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      splashColor: AppColors.transparentColor,
                      highlightColor: AppColors.transparentColor,
                      onTap: () {
                        Get.to(
                          GalleryView(
                            imagesUrl:
                                controller.gameDetails.value!.screenshots!,
                          ),
                          duration: Duration(milliseconds: 500),
                          transition: Transition.fadeIn,
                        );
                      },
                      child: Container(
                        width: screenWidth(2.5),
                        height: screenWidth(3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: AppColors.mainColor,
                          image: DecorationImage(
                            image: NetworkImage(
                              controller
                                  .gameDetails
                                  .value!
                                  .screenshots![index]
                                  .image
                                  .toString(),
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class GameDescriptionWidget extends GetView<GameController> {
  const GameDescriptionWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return SingleChildScrollView(
          child: Column(
            children: [
              Obx(
                () => ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.minHeight,
                    maxHeight: constraints.maxHeight,
                  ),
                  child: controller.isLoading.value
                      ? const CustomShimer(width: double.infinity, height: 160)
                      : Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AnimatedCrossFade(
                                firstChild: SizedBox(
                                  child: Text(
                                    controller
                                            .gameDetails
                                            .value!
                                            .shortDescription ??
                                        'description',
                                    maxLines: 5,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: AppColors.whiteColor,
                                    ),
                                  ),
                                ),
                                secondChild: Text(
                                  controller.gameDetails.value!.description ??
                                      'description',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                                crossFadeState: controller.isExpanded.value
                                    ? CrossFadeState.showSecond
                                    : CrossFadeState.showFirst,
                                duration: const Duration(milliseconds: 300),
                              ),
                              InkWell(
                                splashColor: AppColors.transparentColor,
                                highlightColor: AppColors.transparentColor,
                                onTap: () {
                                  controller.isExpanded.value =
                                      !controller.isExpanded.value;
                                },
                                child: Text(
                                  controller.isExpanded.value
                                      ? 'Show Less'
                                      : 'Show More',
                                  style: const TextStyle(
                                    color: AppColors.mainColor,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class GameAboutWidget extends GetView<GameController> {
  const GameAboutWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(
          () => controller.isLoading.value
              ? const CustomShimer(width: double.infinity, height: 160)
              : controller.gameDetails.value!.minimumSystemRequirements != null
              ? CustomAboutGame()
              : SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _GameRatingWidget extends GetView<GameController> {
  const _GameRatingWidget();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        width: screenWidth(1),
        height: screenWidth(3),
        child: controller.isLoading.value
            ? const CustomShimer(width: double.infinity, height: 270)
            : RatingSummary(
                averageStyle: const TextStyle(
                  color: AppColors.whiteColor,
                  decorationColor: AppColors.whiteColor,
                ),
                color: AppColors.mainColor,
                counter: controller.dummyComments.length,
                average: Random().nextDouble() * 4 + 1,
                showAverage: true,
                counterFiveStars: 6,
                labelStyle: const TextStyle(color: AppColors.yellowColor),
                counterFourStars: 4,
                counterThreeStars: 3,
                counterTwoStars: 2,
                counterOneStars: 1,
              ),
      ),
    );
  }
}
