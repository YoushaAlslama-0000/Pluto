// pluto_app/ui/shared/custom_widgets/interactive_star_rating.dart
import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';

class InteractiveStarRating extends StatelessWidget {
  final int starCount;
  final double rating;
  final Function(double) onRatingChanged;
  final Color color;
  final double size;

  const InteractiveStarRating({
    super.key,
    this.starCount = 5,
    this.rating = 0.0,
    required this.onRatingChanged,
    this.color = AppColors.yellowColor,
    this.size = 35.0,
  });

  Widget buildStar(BuildContext context, int index) {
    Icon icon;
    if (index >= rating) {
      icon = Icon(Icons.star_border, color: Colors.grey[600], size: size);
    } else {
      icon = Icon(Icons.star, color: color, size: size);
    }
    return InkResponse(onTap: () => onRatingChanged(index + 1.0), child: icon);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(starCount, (index) => buildStar(context, index)),
    );
  }
}
