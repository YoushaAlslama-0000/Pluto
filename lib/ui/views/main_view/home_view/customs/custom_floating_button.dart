import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/chat_view/chat_binding.dart';
import 'package:pluto_app/ui/views/chat_view/chat_view.dart';

class CustomFloatingButton extends StatefulWidget {
  const CustomFloatingButton({super.key});

  @override
  State<CustomFloatingButton> createState() => _CustomFloatingButtonState();
}

class _CustomFloatingButtonState extends State<CustomFloatingButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth(7),
      height: screenWidth(7),
      decoration: BoxDecoration(
        boxShadow: const [
          BoxShadow(
            color: AppColors.mainColor,
            blurRadius: 3,
            spreadRadius: 0.1,
            offset: Offset(0, 0),
          ),
        ],
        color: AppColors.blackColor,
        borderRadius: BorderRadius.circular(50),
      ),
      child: IconButton(
        onPressed: () {
          Get.to(
            ChatView(),
            transition: Transition.fade,
            binding: ChatBinding(),
            duration: const Duration(milliseconds: 500),
          );
        },
        icon: const Icon(Icons.reviews_outlined, color: AppColors.mainColor),
      ),
    );
  }
}
