// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_image_container.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_game_rate.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_text.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class CustomComment extends StatelessWidget {
  final String comment;
  final String userName;
  const CustomComment({
    super.key,
    required this.comment,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth(20),
        vertical: screenWidth(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomImage(
                borderRadius: 50,
                containerHeight: screenWidth(10),
                containerWidth: screenWidth(10),
                isIntro: false,
                imagLink: "assets/images/pngs/pg15.jpg",
              ),
              SizedBox(width: screenWidth(50)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(textColor: AppColors.whiteColor, text: userName),
                  CustomRate(
                    iconSize: screenWidth(26),
                    textSize: screenWidth(26),
                  ),
                ],
              ),
              Spacer(),
              Padding(
                padding: EdgeInsetsDirectional.only(bottom: screenWidth(15)),
                child: Icon(Icons.format_quote, color: AppColors.mainColor),
              ),
            ],
          ),
          CustomText(
            maxLines: 2,
            text: comment,
            textColor: AppColors.greyColor,
          ),
        ],
      ),
    );
  }
}
