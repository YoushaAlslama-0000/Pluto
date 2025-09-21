// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_image_container.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_game_rate.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_text.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class CustomSecondGameCard extends StatefulWidget {
  final String gameName;
  final String imageLink;
  const CustomSecondGameCard({
    super.key,
    required this.gameName,
    required this.imageLink,
  });

  @override
  State<CustomSecondGameCard> createState() => _CustomSecondGameCardState();
}

class _CustomSecondGameCardState extends State<CustomSecondGameCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: screenWidth(4),
        height: screenWidth(4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImage(
              borderRadius: 10,
              containerHeight: screenWidth(4.5),
              containerWidth: screenWidth(4.5),
              imagLink: widget.imageLink,
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(top: screenWidth(50)),
              child: CustomText(
                maxLines: 1,
                textColor: AppColors.whiteColor,
                text: widget.gameName,
                textSize: screenWidth(26),
                textWeight: FontWeight.bold,
              ),
            ),
            CustomRate(iconSize: screenWidth(28), textSize: screenWidth(28)),
          ],
        ),
      ),
    );
  }
}
