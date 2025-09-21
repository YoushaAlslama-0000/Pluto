import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_title.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/main_view/favorite_view/favorite_controller.dart'; // استبدل بالمسار الصحيح

class FavoriteView extends StatelessWidget {
  FavoriteView({super.key});

  final FavoritesController controller = Get.put(FavoritesController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        leading: SizedBox(),
        leadingWidth: 0,
        title: const CustomTitle(title: "My Favorites"),
      ),
      body: Obx(() {
        if (controller.favoriteGames.isEmpty) {
          return const Center(
            child: Text(
              "There is no games here",
              style: TextStyle(color: AppColors.whiteColor),
            ),
          );
        } else {
          return Obx(
            () => ListView.builder(
              itemCount: controller.favoriteGames.length,
              itemBuilder: (context, index) {
                final game = controller.favoriteGames[index];
                return Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: screenWidth(40),
                    horizontal: screenWidth(30),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.secondBlackColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: screenWidth(1),
                    height: screenWidth(5),
                    child: ListTile(
                      leading: Container(
                        width: screenWidth(6),
                        height: screenWidth(5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: AppColors.mainColor,
                          image: DecorationImage(
                            image: NetworkImage(game.thumbnail!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title: Text(
                        game.title ?? "",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: screenWidth(22),
                        ),
                      ),
                      subtitle: Text(
                        game.genre ?? '',
                        style: TextStyle(
                          color: AppColors.greyColor,
                          fontSize: screenWidth(26),
                        ),
                      ),
                      onTap: () => controller.navigateToGameDetails(game.id!),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.favorite,
                          color: AppColors.mainColor,
                          size: screenWidth(12),
                        ),
                        onPressed: () =>
                            controller.removeFromFavorites(context, game),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        }
      }),
    );
  }
}
