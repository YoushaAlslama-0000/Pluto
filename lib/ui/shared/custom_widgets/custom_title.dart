import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class CustomTitle extends StatelessWidget {
  final String title;
  const CustomTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: AppColors.whiteColor,
        fontSize: screenWidth(18),
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
