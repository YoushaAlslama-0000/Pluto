// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_game_rate.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_loading_widget.dart';
import 'package:pluto_app/ui/shared/utils.dart';

import 'package:get/get.dart';
import 'package:pluto_app/ui/views/main_view/home_view/home_controller.dart';

class CustomThirdGameCard extends StatefulWidget {
  final int index;
  final String imageLink;
  final String title;
  final Widget? favIcon;
  final String cat;
  final Function? favFun;
  final bool? isFavorite;
  const CustomThirdGameCard({
    super.key,
    this.isFavorite,
    required this.imageLink,
    required this.title,
    required this.cat,
    this.favFun,
    this.favIcon,
    required this.index,
  });

  @override
  State<CustomThirdGameCard> createState() => _CustomThirdGameCardState();
}

class _CustomThirdGameCardState extends State<CustomThirdGameCard> {
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth(20),
          vertical: screenWidth(100),
        ),
        child: controller.allGames.isEmpty
            ? CustomShimer(width: screenWidth(10), height: screenWidth(5))
            : Container(
                width: screenWidth(10),
                height: screenWidth(5),
                decoration: BoxDecoration(
                  color: AppColors.secondBlackColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: screenWidth(6),
                        height: screenWidth(6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: AppColors.mainColor,
                          image: DecorationImage(
                            image: NetworkImage(widget.imageLink),
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.only(
                          start: screenWidth(30),
                        ),
                        child: SizedBox(
                          width: screenWidth(2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                widget.title,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.whiteColor,
                                  fontSize: screenWidth(22),
                                ),
                              ),
                              Text(
                                widget.cat,
                                style: TextStyle(color: AppColors.greyColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Spacer(),
                      CustomRate(
                        textSize: screenWidth(30),
                        iconSize: screenWidth(30),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
