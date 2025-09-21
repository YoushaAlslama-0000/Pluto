// pluto_app/ui/views/main_view/profile_view/profile_view_controller.dart
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
// --- NEW: Import the flutter_svg package ---
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:io';
import 'package:pluto_app/data/repository/shared_prefrence_repository.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_text_filed.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/edit_account_view/edit_account_binding.dart';
import 'package:pluto_app/ui/views/main_view/favorite_view/favorite_controller.dart';
import 'package:pluto_app/ui/views/splash-view/splash_view.dart';
import 'package:pluto_app/ui/views/edit_account_view/edit_account_controller.dart';
import 'package:pluto_app/ui/views/edit_account_view/edit_account_view.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileController extends GetxController {
  final FavoritesController favoritesController =
      Get.find<FavoritesController>();
  final SharedPrefrenceRepository _prefs = SharedPrefrenceRepository();

  final Rx<File?> image = Rx<File?>(null);
  late final RxString username;
  late final RxString useremail;

  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  void _loadInitialData() {
    final userData = _prefs.getUserData();
    username = (userData.isNotEmpty ? userData[0] : 'Guest').obs;
    useremail = (userData.length > 1 ? userData[1] : 'No Email').obs;

    final imagePath = _prefs.getProfileImagePath();
    if (imagePath.isNotEmpty) {
      image.value = File(imagePath);
    }
  }

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      image.value = File(pickedFile.path);
      _prefs.setProfileImagePath(pickedFile.path);
    }
  }

  // --- UPDATED: The bottom sheet now uses SvgPicture.asset ---
  void showContactSupportBottomShit(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.blackColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Contact Support",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: screenWidth(20),
                  color: AppColors.mainColor,
                ),
              ),
              SizedBox(height: screenWidth(20)),
              ListTile(
                // Use SvgPicture for Telegram
                leading: SvgPicture.asset(
                  'assets/images/svgs/telegram.svg',
                  width: 24, // Set a fixed size for consistency
                  height: 24,
                ),
                title: const Text(
                  'Telegram',
                  style: TextStyle(color: AppColors.whiteColor),
                ),
                onTap: () => _lunchURL('https://t.me/yousefA820'),
              ),
              const Divider(
                thickness: 0.3,
                color: AppColors.yellowColor,
                indent: 16,
                endIndent: 16,
              ),
              ListTile(
                // Use SvgPicture for WhatsApp
                leading: SvgPicture.asset(
                  'assets/images/svgs/whatsapp.svg',
                  width: 24,
                  height: 24,
                ),
                title: const Text(
                  'WhatsApp',
                  style: TextStyle(color: AppColors.whiteColor),
                ),
                onTap: () => _lunchURL('https://wa.me/+963996878820'),
              ),
              const Divider(
                thickness: 0.3,
                color: AppColors.yellowColor,
                indent: 16,
                endIndent: 16,
              ),
              ListTile(
                // Use SvgPicture for Facebook
                leading: SvgPicture.asset(
                  'assets/images/svgs/facebook.svg',
                  width: 24,
                  height: 24,
                ),
                title: const Text(
                  'Facebook',
                  style: TextStyle(color: AppColors.whiteColor),
                ),
                onTap: () => _lunchURL('https://www.facebook.com/yousefA820'),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _lunchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $uri');
    }
  }

  Future<void> logout() async {
    await _prefs.pref.clear();
    await favoritesController.favoritesBox.clear();
    Get.offAll(() => SplashView(), transition: Transition.fade);
  }

  void showPasswordConfirmationDialog(BuildContext context) {
    final TextEditingController passwordController = TextEditingController();
    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.blackColor,
        surfaceTintColor: AppColors.overlayColor,
        shadowColor: AppColors.secondBlackColor,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          "Enter Your Password",
          style: TextStyle(
            color: AppColors.whiteColor,
            fontWeight: FontWeight.bold,
            fontSize: screenWidth(24),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(
              hintText: 'Enter your password',
              title: 'Password',
              obscureText: true,
              controller: passwordController,
              prefexIcon: const Icon(Icons.lock),
              prefexIconColor: AppColors.yellowColor,
              keyboardType: TextInputType.visiblePassword,
            ),
          ],
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Get.back();
                },
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: AppColors.yellowColor),
                ),
              ),
              const SizedBox(width: 8),
              CustomButton(
                buttonColor: AppColors.mainColor,
                buttonText: 'Confirm',
                buttonWidth: screenWidth(5),
                fontSize: screenWidth(26),
                buttonHieght: screenHeight(30),
                onTap: () {
                  _verifyPassword(passwordController.text);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _verifyPassword(String enteredPassword) {
    final userData = _prefs.getUserData();
    if (userData.length > 2 && enteredPassword == userData[2]) {
      Get.back();
      Get.put(EditAccountController());
      Get.to(() => const EditAccountView(),
      binding:EditAccountBinding() );
    } else {
      Get.snackbar(
        'Wrong Password',
        'Incorrect password, please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
      );
    }
  }
}
