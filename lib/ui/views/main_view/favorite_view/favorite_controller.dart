import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/material.dart';
import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/game_view/game_view.dart';
import 'package:pluto_app/ui/views/game_view/game_binding.dart';
import 'package:pluto_app/ui/views/game_view/game_controller.dart';

class FavoritesController extends GetxController {
  Box<MainGameModel> get favoritesBox => Hive.box<MainGameModel>('favorites');

  final RxList<MainGameModel> favoriteGames = Hive.box<MainGameModel>(
    'favorites',
  ).values.toList().obs;

  void removeFromFavorites(BuildContext context, MainGameModel game) async {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.blackColor,
        surfaceTintColor: AppColors.overlayColor,
        shadowColor: AppColors.secondBlackColor,
        elevation: 3,
        title: const Text(
          "Confirm Remove",
          style: TextStyle(color: AppColors.mainColor),
        ),
        content: Text(
          'Are you sure about removing " ${game.title!} " from your favorites ? ',
          style: const TextStyle(color: AppColors.whiteColor),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              "Cencel",
              style: TextStyle(color: AppColors.yellowColor),
            ),
          ),
          CustomButton(
            buttonColor: AppColors.mainColor,
            buttonText: "Remove",
            buttonWidth: screenWidth(6),
            buttonHieght: screenWidth(10),
            fontSize: screenWidth(26),
            onTap: () async {
              final keyToRemove = favoritesBox.keys.firstWhere(
                (key) => favoritesBox.get(key)?.id == game.id,
                orElse: () => null,
              );
              if (keyToRemove != null) {
                await favoritesBox.delete(keyToRemove);
                favoriteGames.removeWhere((element) => element.id == game.id);
                Get.back();
                update();
                Get.snackbar(
                  "Remove Done",
                  "${game.title} has been removed from your favorites",
                  backgroundColor: AppColors.mainColor,
                  colorText: AppColors.whiteColor,
                );
              }
            },
          ),
        ],
      ),
    );
  }

  void navigateToGameDetails(int gameId) {
    Get.delete<GameController>();
    Get.to(
      () => const GameView(),
      arguments: gameId,
      binding: GameViewBinding(),
      transition: Transition.fade,
      duration: const Duration(milliseconds: 500),
    );
  }
}
