// pluto_app/ui/views/filter_view/filter_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_see_all.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_title.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/filter_view/filter_controller.dart';

class FilterView extends StatelessWidget {
  final FilterViewController controller = Get.put(FilterViewController());

  FilterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        // Added an AppBar for better navigation and title
        backgroundColor: AppColors.blackColor,
        elevation: 0,
        title: const CustomTitle(title: "Filter Games"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.whiteColor),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth(20)),
        child: ListView(
          children: [
            SizedBox(height: screenWidth(20)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth(50),
                vertical: screenWidth(40),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CustomTitle(title: "Categories"),
                  InkWell(
                    splashColor: AppColors.transparentColor,
                    highlightColor: AppColors.transparentColor,
                    onTap: () {
                      controller.isClicked.value = !controller.isClicked.value;
                    },
                    child: Obx(
                      () => CustomSeeAll(
                        // Made it reactive
                        icon: !controller.isClicked.value
                            ? Icons.arrow_forward_ios_outlined
                            : Icons.keyboard_arrow_down_sharp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: screenWidth(20)),
            Obx(
              () => Wrap(
                spacing: 8, // Added more spacing
                runSpacing: 8,
                children: List.generate(
                  controller.isClicked.value
                      ? controller.categories.length
                      : 9, // Show a fixed number when collapsed
                  (index) {
                    return Obx(
                      () => InkWell(
                        onTap: () => controller.toggleCategory(index),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1,
                              color: controller.selectedCategories[index]
                                  ? AppColors.mainColor
                                  : AppColors.whiteColor.withOpacity(0.5),
                            ),
                            color: controller.selectedCategories[index]
                                ? AppColors.mainColor
                                : AppColors.transparentColor,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Text(
                            controller.categories[index],
                            style: const TextStyle(color: AppColors.whiteColor),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: screenWidth(15)),
            const CustomTitle(title: "Age Group"),
            SizedBox(height: screenWidth(20)),
            Padding(
              padding: EdgeInsetsDirectional.only(end: screenWidth(2)),
              child: Obx(() {
                return DropdownButton<String>(
                  isExpanded: true,
                  menuMaxHeight: 200,
                  dropdownColor: AppColors.secondBlackColor,
                  elevation: 10,
                  iconEnabledColor: AppColors.mainColor,
                  hint: const Text(
                    'Select Age Group',
                    style: TextStyle(color: AppColors.whiteColor),
                  ),
                  value: controller.selectedAgeGroup.value.isEmpty
                      ? null
                      : controller.selectedAgeGroup.value,
                  onChanged: (newValue) {
                    controller.setSelectedAgeGroup(newValue!);
                  },
                  items: controller.ageGroups.map((String ageGroup) {
                    return DropdownMenuItem<String>(
                      value: ageGroup,
                      child: Text(
                        ageGroup,
                        style: const TextStyle(color: AppColors.whiteColor),
                      ),
                    );
                  }).toList(),
                );
              }),
            ),
            SizedBox(height: screenWidth(20)),
            const CustomTitle(title: "Gender"),
            Row(
              children: [
                Expanded(
                  child: Obx(
                    () => RadioListTile<String>(
                      title: const Text(
                        'Male',
                        style: TextStyle(color: Colors.white),
                      ),
                      value: 'Male',
                      groupValue: controller.selectedGender.value,
                      onChanged: (value) {
                        controller.selectedGender.value = value!;
                      },
                      activeColor: AppColors.mainColor,
                    ),
                  ),
                ),
                Expanded(
                  child: Obx(
                    () => RadioListTile<String>(
                      title: const Text(
                        'Female',
                        style: TextStyle(color: Colors.white),
                      ),
                      value: 'Female',
                      groupValue: controller.selectedGender.value,
                      onChanged: (value) {
                        controller.selectedGender.value = value!;
                      },
                      activeColor: AppColors.mainColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: screenWidth(20)),
            const CustomTitle(title: "Game Rate"),
            SizedBox(height: screenWidth(20)),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    cursorColor: AppColors.mainColor,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.black),
                    decoration: const InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.mainColor),
                      ),
                      hintText: 'Min Rating',
                      filled: true,
                      fillColor: AppColors.whiteColor,
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => controller.minRating.value = value,
                  ),
                ),
                SizedBox(width: screenWidth(20)),
                Expanded(
                  child: TextField(
                    cursorColor: AppColors.mainColor,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.black),
                    decoration: const InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.mainColor),
                      ),
                      hintText: 'Max Rating',
                      filled: true,
                      fillColor: AppColors.whiteColor,
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => controller.maxRating.value = value,
                  ),
                ),
              ],
            ),
            SizedBox(height: screenWidth(10)),

            // --- UPDATED: The button now calls the new function ---
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0),
              child: CustomButton(
                buttonText: 'Show Results',
                buttonColor: AppColors.mainColor,
                onTap: controller.applyFiltersAndShowResults,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
