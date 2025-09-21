import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class GalleryView extends StatelessWidget {
  final List<Screenshots> imagesUrl;

  const GalleryView({super.key, required this.imagesUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: screenWidth(4)),
            child: PageView.builder(
              physics: AlwaysScrollableScrollPhysics(),
              itemCount: imagesUrl.length,
              itemBuilder: (context, index) {
                return Ink.image(
                  fit: BoxFit.contain,
                  image: NetworkImage(imagesUrl[index].image.toString()),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(
              top: screenWidth(8),
              start: screenWidth(40),
            ),
            child: InkWell(
              onTap: () {
                Get.back();
              },
              child: Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.mainColor,
                size: screenWidth(10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
