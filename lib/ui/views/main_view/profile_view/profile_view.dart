// pluto_app/ui/views/main_view/profile_view/profile_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pluto_app/data/repository/shared_prefrence_repository.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_profile_constans.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_title.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_image_picker_sheet.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/main_view/profile_view/custom_row.dart';
import 'package:pluto_app/ui/views/main_view/profile_view/profile_controller.dart';
import 'package:pluto_app/ui/views/terms_view/terms_bindings.dart';
import 'package:pluto_app/ui/views/terms_view/terms_view.dart';

class ProfileView extends GetView<ProfileController> {
 const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: screenWidth(10),
                    horizontal: screenWidth(30),
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          // --- UPDATED: Using the new reusable widget ---
                          showModalBottomSheet(
                            context: context,
                            backgroundColor: Colors
                                .transparent, // Important for rounded corners
                            builder: (BuildContext context) {
                              return ImageSourceSheet(
                                onImageSourceSelected: (ImageSource source) {
                                  controller.pickImage(source);
                                },
                              );
                            },
                          );
                        },
                        child: Obx(() {
                          return CircleAvatar(
                            radius: 45,
                            backgroundColor:
                                AppColors.secondBlackColor, // Fallback color
                            backgroundImage: controller.image.value != null
                                ? FileImage(controller.image.value!)
                                : null,
                            child: controller.image.value == null
                                ? const Icon(
                                    Icons.person,
                                    size: 50,
                                    color: AppColors.mainColor,
                                  )
                                : null,
                          );
                        }),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        // Use Expanded to prevent overflow
                        child: Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.username.value,
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  fontSize: screenWidth(18),
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.whiteColor,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                controller.useremail.value,
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                SizedBox(height: screenWidth(20)),
                const CustomTitle(title: 'Statistics'),
                SizedBox(height: screenWidth(20)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomInfo(
                      isProfile: true,
                      title: 'Games Played',
                      view: SharedPrefrenceRepository()
                          .getGamesPlayedNum()
                          .toString(),
                      widthNum: 3.3,
                    ),
                    Obx(
                      () => CustomInfo(
                        isProfile: true,
                        title: 'Favorite Games',
                        view: controller
                            .favoritesController
                            .favoriteGames
                            .length
                            .toString(),
                        widthNum: 2.5,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenWidth(20)),
                const Divider(),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(start: screenWidth(20)),
            child: const CustomTitle(title: "Settings"),
          ),
          SizedBox(height: screenWidth(20)),
          Material(
            elevation: 5,
            borderRadius: BorderRadius.circular(10),
            color: AppColors.blackColor,
            shadowColor: AppColors.mainColor,
            child: Column(
              children: [
                InkWell(
                  onTap: () {
                    controller.showPasswordConfirmationDialog(context);
                  },
                  child: const CustomRow(
                    icon: Icons.key,
                    text: "Edit Login Details",
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(
                      () => TermsView(),
                      transition: Transition.fade,
                      binding: TermsBinding(),
                      duration: const Duration(milliseconds: 500),
                    );
                  },
                  child: const CustomRow(
                    icon: Icons.filter_frames_outlined,
                    text: "Terms & Conditions",
                  ),
                ),
                InkWell(
                  onTap: () {
                    controller.showContactSupportBottomShit(context);
                  },
                  child: const CustomRow(
                    icon: Icons.support_agent_outlined,
                    text: "Help & Support",
                  ),
                ),
                InkWell(
                  onTap: () {
                    // This now calls the fixed logout method
                    controller.logout();
                  },
                  child: const CustomRow(
                    isEnd: true,
                    icon: Icons.logout_outlined,
                    text: "Log Out",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
