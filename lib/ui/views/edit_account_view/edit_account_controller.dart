import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/data/repository/shared_prefrence_repository.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/views/main_view/profile_view/profile_controller.dart';

class EditAccountController extends GetxController {
  final SharedPrefrenceRepository _prefs = SharedPrefrenceRepository();
  final ProfileController _profileController = Get.find<ProfileController>();

  late final TextEditingController nameController;
  late final TextEditingController emailController;

  // --- NEW: To store the original values for comparison ---
  late String _initialName;
  late String _initialEmail;

  @override
  void onInit() {
    super.onInit();
    final userData = _prefs.getUserData();

    // Store original values
    _initialName = userData.isNotEmpty ? userData[0] : '';
    _initialEmail = userData.length > 1 ? userData[1] : '';

    // Initialize controllers with these values
    nameController = TextEditingController(text: _initialName);
    emailController = TextEditingController(text: _initialEmail);
  }

  // --- FIXED: saveChanges logic is now completely corrected ---
  void saveChanges() {
    final newName = nameController.text.trim();
    final newEmail = emailController.text.trim();

    // 1. Validate the email format first.
    if (!GetUtils.isEmail(newEmail)) {
      Get.snackbar(
        'Invalid Email',
        'Please enter a valid email address.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
      );
      return;
    }

    // 2. Check if any changes were actually made by comparing with the initial values.
    if (newName == _initialName && newEmail == _initialEmail) {
      Get.snackbar(
        'No Changes',
        'You have not made any changes.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: AppColors.whiteColor,
      );
      return;
    }

    // 3. If validation and checks pass, proceed with saving.
    _prefs.updateUserInfo(newName: newName, newEmail: newEmail);

    // 4. Update the ProfileViewController's state directly for instant UI refresh.
    _profileController.username.value = newName;
    _profileController.useremail.value = newEmail;

    // 5. Show a success message.
    Get.back();
    Get.snackbar(
      'Success',
      'Your information has been updated.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.greenColor,
      colorText: AppColors.whiteColor,
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
