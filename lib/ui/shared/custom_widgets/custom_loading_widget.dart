import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:shimmer/shimmer.dart';

class CustomShimer extends StatelessWidget {
  final double width;
  final double height;
  const CustomShimer({super.key, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: width,
        height: height,
        child: Shimmer.fromColors(
          baseColor: AppColors.greyColor,
          highlightColor: AppColors.secondBlackColor,
          enabled: true,
          period: const Duration(seconds: 2),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SpinKitCircle(
                  color: AppColors.secondBlackColor,
                  size: screenWidth(8),
                ),
                const Text("Loading"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
