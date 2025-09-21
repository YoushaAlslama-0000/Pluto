import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';

class CustomButton extends StatefulWidget {
  final String buttonText;
  final Color buttonColor;
  final Color? textColor;
  final double? buttonWidth;
  final double? buttonHieght;
  final double? fontSize;
  final Color? buttonBorderColor;
  final Function onTap;

  const CustomButton({
    super.key,
    required this.buttonText,
    required this.buttonColor,
    required this.onTap,
    this.buttonBorderColor,
    this.textColor,
    this.buttonWidth,
    this.buttonHieght,
    this.fontSize,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        widget.onTap();
      },
      child: Container(
        width: widget.buttonWidth ?? screenWidth(1.1),
        height: widget.buttonHieght ?? screenWidth(9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            width: 2,
            color: widget.buttonBorderColor == null
                ? AppColors.transparentColor
                : widget.buttonBorderColor!,
          ),
          color: widget.buttonColor,
        ),
        child: Center(
          child: Text(
            widget.buttonText,
            style: TextStyle(
              fontSize: widget.fontSize ?? screenWidth(20),
              color: widget.textColor == null
                  ? AppColors.whiteColor
                  : widget.textColor!,
            ),
          ),
        ),
      ),
    );
  }
}
