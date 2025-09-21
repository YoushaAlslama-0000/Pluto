// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_third_game_card.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_title.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/game_view/game_view.dart';
import 'package:pluto_app/ui/views/game_view/game_binding.dart';

class GamesByCategoreyView extends StatelessWidget {
  final String titel;
  final int pageindex;
  final List<MainGameModel> gameList;
  const GamesByCategoreyView({
    super.key,
    required this.gameList,
    required this.titel,
    required this.pageindex,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: ListView(
        physics: NeverScrollableScrollPhysics(),
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: CustomTitle(title: '${titel.capitalizeFirst} Games'),
          ),
          SizedBox(
            width: screenWidth(1),
            height: screenHeight(1),
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              itemCount: gameList.length,
              // physics: NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: () {
                    Get.to(
                      () => const GameView(),
                      arguments: gameList[index].id!,
                      binding: GameViewBinding(),
                      transition: Transition.fade,
                      duration: Duration(milliseconds: 500),
                    );
                  },
                  child: CustomThirdGameCard(
                    index: index,
                    cat: gameList[index].genre.toString(),
                    imageLink: gameList[index].thumbnail.toString(),
                    title: gameList[index].title.toString(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
