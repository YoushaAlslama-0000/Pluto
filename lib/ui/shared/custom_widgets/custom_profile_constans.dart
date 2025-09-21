// ignore_for_file: prefer_if_null_operators

import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class CustomInfo extends StatefulWidget {
  final String title;
  final String view;
  final bool? isProfile;
  final double widthNum;
  final int? maxLines;
  const CustomInfo({
    super.key,
    required this.title,
    required this.view,
    required this.widthNum,
    this.maxLines,
    this.isProfile,
  });

  @override
  State<CustomInfo> createState() => _CustomInfoState();
}

class _CustomInfoState extends State<CustomInfo> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: screenWidth(widget.widthNum),
      child: Column(
        crossAxisAlignment: widget.isProfile != null
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: TextStyle(
              color: AppColors.whiteColor,
              fontSize: screenWidth(24),
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            widget.view,
            maxLines: widget.maxLines == null ? 2 : widget.maxLines,
            style: TextStyle(
              overflow: TextOverflow.ellipsis,
              color: AppColors.yellowColor,
              fontSize: screenWidth(28),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
