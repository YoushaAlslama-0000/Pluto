import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_game_rate.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_loading_widget.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/game_view/game_view.dart';
import 'package:pluto_app/ui/views/game_view/game_binding.dart';
import 'package:pluto_app/ui/views/main_view/home_view/home_controller.dart';

class CustomFirstGameCard extends StatefulWidget {
  final int index;
  const CustomFirstGameCard({super.key, required this.index});

  @override
  State<CustomFirstGameCard> createState() => _CustomFirstGameCardState();
}

class _CustomFirstGameCardState extends State<CustomFirstGameCard> {
  final HomeController controller = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.allGames.isEmpty || controller.isLoading.value
          ? CustomShimer(width: screenWidth(2), height: screenWidth(1.4))
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                splashColor: AppColors.transparentColor,
                highlightColor: AppColors.transparentColor,
                onTap: () {
                  Get.to(
                    () => const GameView(),
                    arguments: controller.allGames[widget.index].id!,
                    binding: GameViewBinding(),
                    transition: Transition.fade,
                    duration: const Duration(milliseconds: 500),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: screenWidth(2),
                    height: screenWidth(1.4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: screenWidth(1.9),
                          height: screenWidth(4),
                          decoration: BoxDecoration(
                            color: AppColors.yellowColor,
                            image: DecorationImage(
                              image: NetworkImage(
                                controller.allGames[widget.index].thumbnail
                                    .toString(),
                              ),
                              fit: BoxFit.fitWidth,
                            ),
                            borderRadius: BorderRadius.circular(1),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.only(
                            top: screenWidth(50),
                            bottom: screenWidth(60),
                          ),
                          child: SizedBox(
                            width: screenWidth(2),
                            child: Text(
                              controller.allGames[widget.index].title
                                  .toString(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.whiteColor,
                                overflow: TextOverflow.ellipsis,
                                wordSpacing: 4,
                                fontWeight: FontWeight.bold,
                                fontSize: screenWidth(27),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              controller.allGames[widget.index].genre
                                  .toString(),
                              style: TextStyle(
                                color: AppColors.greyColor,
                                fontSize: screenWidth(30),
                              ),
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
                ),
              ),
            ),
    );
  }
}
