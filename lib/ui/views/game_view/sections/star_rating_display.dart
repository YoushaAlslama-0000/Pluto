// pluto_app/ui/shared/custom_widgets/star_rating_display.dart
import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';

class StarRatingDisplay extends StatelessWidget {
  final double rating;
  final double size;
  final Color color;

  const StarRatingDisplay({
    super.key,
    required this.rating,
    this.size = 20.0,
    this.color = AppColors.yellowColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        IconData iconData;
        if (index >= rating) {
          // If the index is greater than or equal to the rating, the star is empty.
          iconData = Icons.star_border;
        } else if (index > rating - 1 && index < rating) {
          // If the index is between (rating - 1) and rating, it's a half star.
          iconData = Icons.star_half;
        } else {
          // Otherwise, it's a full star.
          iconData = Icons.star;
        }
        return Icon(iconData, size: size, color: color);
      }),
    );
  }
}
