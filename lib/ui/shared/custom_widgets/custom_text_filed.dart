import 'package:flutter/material.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';

// ignore: must_be_immutable
class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  bool? obscureText;
  final String title;

  final dynamic onChanged;
  final FocusNode? focusNode;
  final String hintText;
  final Widget? prefexIcon;
  final Color prefexIconColor;
  Widget? suffixIcon;
  final Function? ontap;
  CustomTextField({
    super.key,
    required this.controller,
    required this.obscureText,
    required this.title,
    required this.hintText,
    this.ontap,
    this.suffixIcon,
    this.prefexIcon,
    this.focusNode,
    required this.prefexIconColor,
    this.onChanged,
    required TextInputType keyboardType,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  //  final CustomTextFieldController mcontroller=Get.put(CustomTextFieldController());
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: screenWidth(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            onChanged: widget.onChanged,
            focusNode: widget.focusNode,
            controller: widget.controller,
            cursorColor: widget.prefexIconColor,
            style: TextStyle(
              color: AppColors.whiteColor,
              fontWeight: FontWeight.bold,
            ),
            obscureText: widget.obscureText ?? false,
            decoration: InputDecoration(
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: widget.prefexIconColor),
              ),
              border: UnderlineInputBorder(),
              hintText: widget.hintText,
              hintStyle: TextStyle(color: AppColors.greyColor),
              prefixIcon: widget.prefexIcon,
              prefixIconColor: widget.prefexIconColor,
              suffixIcon: widget.suffixIcon,
              suffixIconColor: widget.prefexIconColor,
            ),
          ),
        ],
      ),
    );
  }
}
