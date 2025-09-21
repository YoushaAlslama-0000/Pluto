import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_text.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class CustomRow extends StatelessWidget {
  final bool? isEnd;
  final IconData icon;
  final String text;
  const CustomRow({
    super.key,
    required this.icon,
    required this.text,
    this.isEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
      child: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(
                  icon,
                  color: AppColors.yellowColor,
                  size: screenWidth(15),
                ),
              ),
              CustomText(
                text: text,
                textColor: AppColors.whiteColor,
                textSize: screenWidth(20),
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios, color: AppColors.whiteColor),
            ],
          ),
          isEnd == null
              ? const Divider(
                  thickness: 0.2,
                  color: AppColors.mainColor,
                  indent: 20,
                  endIndent: 20,
                )
              : SizedBox(width: screenWidth(1), height: screenWidth(30)),
        ],
      ),
    );
  }
}
