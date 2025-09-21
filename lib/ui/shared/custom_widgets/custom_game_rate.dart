import 'dart:math';

import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_text.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class CustomRate extends StatelessWidget {
  final double iconSize;
  final double textSize;
  const CustomRate({super.key, required this.iconSize, required this.textSize});
  static double rate = Random().nextDouble();
  @override
  Widget build(BuildContext context) {
    double rate = Random().nextDouble();
    return Row(
      children: [
        CustomText(
          textColor: AppColors.greyColor,
          text: (rate * 4 + 1).toStringAsFixed(1),
          textSize: textSize,
        ),
        SizedBox(width: screenWidth(100)),
        Icon(Icons.star, color: AppColors.yellowColor, size: iconSize),
      ],
    );
  }
}
