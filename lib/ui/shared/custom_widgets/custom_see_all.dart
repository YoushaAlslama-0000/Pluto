import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class CustomSeeAll extends StatefulWidget {
  final IconData icon;
  const CustomSeeAll({super.key, required this.icon});

  @override
  State<CustomSeeAll> createState() => _CustomSeeAllState();
}

class _CustomSeeAllState extends State<CustomSeeAll> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "See all",
          style: TextStyle(
            color: AppColors.yellowColor,
            fontSize: screenWidth(28),
            fontWeight: FontWeight.bold,
          ),
        ),
        Icon(widget.icon, color: AppColors.yellowColor, size: screenWidth(26)),
      ],
    );
  }
}
