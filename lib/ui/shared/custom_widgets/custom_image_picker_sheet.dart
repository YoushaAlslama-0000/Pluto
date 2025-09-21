// pluto_app/ui/shared/custom_widgets/image_source_sheet.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pluto_app/ui/shared/colors.dart';

class ImageSourceSheet extends StatelessWidget {
  final Function(ImageSource) onImageSourceSelected;

  const ImageSourceSheet({super.key, required this.onImageSourceSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.secondBlackColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(
                Icons.photo_library,
                color: AppColors.mainColor,
              ),
              title: const Text(
                'Gallery',
                style: TextStyle(color: AppColors.whiteColor),
              ),
              onTap: () {
                onImageSourceSelected(ImageSource.gallery);
                Get.back(); // Close the bottom sheet
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.photo_camera,
                color: AppColors.mainColor,
              ),
              title: const Text(
                'Camera',
                style: TextStyle(color: AppColors.whiteColor),
              ),
              onTap: () {
                onImageSourceSelected(ImageSource.camera);
                Get.back(); // Close the bottom sheet
              },
            ),
          ],
        ),
      ),
    );
  }
}
