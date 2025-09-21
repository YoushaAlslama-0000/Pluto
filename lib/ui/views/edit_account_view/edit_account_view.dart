// pluto_app/ui/views/main_view/profile_view/edit_account_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_text_filed.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_title.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/edit_account_view/edit_account_controller.dart';

class EditAccountView extends GetView<EditAccountController> {
  // Use GetView for cleaner controller access
  const EditAccountView({super.key});

  @override
  Widget build(BuildContext context) {
    // // Controller is automatically found by GetView
    //Edit Here
    // final EditAccountController controller = Get.find();

    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        title: const CustomTitle(title: "Edit Account Details"),
        // Use a themed back button
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.whiteColor),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomTextField(
              hintText: 'Enter new username',
              title: 'User Name',
              controller: controller.nameController,
              prefexIcon: const Icon(Icons.person),
              prefexIconColor: AppColors.yellowColor,
              keyboardType: TextInputType.name,
              obscureText: null,
            ),
            CustomTextField(
              hintText: 'Enter new e-mail',
              title: 'User e-mail',
              controller: controller.emailController,
              prefexIcon: const Icon(Icons.mail),
              prefexIconColor: AppColors.yellowColor,
              keyboardType: TextInputType.emailAddress,
              obscureText: null,
            ),
            SizedBox(height: screenWidth(10)),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomButton(
                buttonColor: AppColors.mainColor,
                buttonText: "Save Changes",
                onTap: controller.saveChanges, // Directly call the fixed method
                textColor: AppColors.whiteColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
