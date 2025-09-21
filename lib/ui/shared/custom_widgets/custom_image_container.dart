import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';

class CustomImage extends StatefulWidget {
  final double borderRadius;
  final double containerHeight;
  final double containerWidth;
  final dynamic imagLink;
  final bool? isIntro;
  const CustomImage({
    super.key,
    required this.borderRadius,
    required this.containerHeight,
    required this.containerWidth,
    required this.imagLink,
    this.isIntro,
  });

  @override
  State<CustomImage> createState() => _CustomImageState();
}

class _CustomImageState extends State<CustomImage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.containerWidth,
      height: widget.containerHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        color: AppColors.secondBlackColor,
        image: widget.isIntro != null
            ? DecorationImage(
                image: AssetImage(widget.imagLink),
                fit: BoxFit.cover,
              )
            : DecorationImage(
                image: NetworkImage(widget.imagLink),
                fit: BoxFit.cover,
              ),
      ),
    );
  }
}
