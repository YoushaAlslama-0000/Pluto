import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class CustomSection extends StatefulWidget {
  final String text;
  final Color containerColor;
  const CustomSection({
    super.key,
    required this.text,
    required this.containerColor,
  });

  @override
  State<CustomSection> createState() => _CustomSectionState();
}

class _CustomSectionState extends State<CustomSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          width: screenWidth(5),
          height: screenWidth(100),
          color: widget.containerColor,
          duration: const Duration(milliseconds: 500),
        ),
        Text(widget.text, style: TextStyle(color: AppColors.greyColor)),
      ],
    );
  }
}
