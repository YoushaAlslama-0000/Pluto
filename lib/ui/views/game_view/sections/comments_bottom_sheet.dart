// pluto_app/ui/shared/custom_widgets/comments_bottom_sheet.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/views/game_view/game_controller.dart';
import 'package:pluto_app/ui/views/game_view/sections/comment_card.dart';
import 'package:pluto_app/ui/views/game_view/sections/interactive_star_rating.dart';

class CommentsBottomSheet extends GetView<GameController> {
  const CommentsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    // We wrap the content in a SingleChildScrollView and use padding to handle the keyboard.
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.secondBlackColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        // Limit the height to 90% of the screen to prevent it from taking full height
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              // The list of comments should be flexible
              Expanded(
                child: Obx(
                  () => ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    shrinkWrap: true,
                    itemCount: controller.dummyComments.length,
                    itemBuilder: (context, index) {
                      return CommentCard(
                        comment: controller.dummyComments[index],
                      );
                    },
                  ),
                ),
              ),
              _buildAddCommentSection(),
            ],
          ),
        ),
      ),
    );
  }

  // --- REORDERED and redesigned "Add Comment" section ---
  Widget _buildAddCommentSection() {
    return Obx(() {
      if (controller.hasUserCommented.value) return const SizedBox.shrink();

      return Container(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: AppColors.mainColor.withOpacity(0.2),
              width: 1,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Rate your experience',
              style: TextStyle(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            // 1. Interactive Star Rating first
            InteractiveStarRating(
              rating: controller.newUserRating.value,
              onRatingChanged: (rating) {
                controller.newUserRating.value = rating;
              },
            ),
            const SizedBox(height: 20),
            // 2. Comment TextField below
            Container(
              decoration: BoxDecoration(
                color: AppColors.blackColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: controller.newCommentController,
                style: const TextStyle(color: AppColors.whiteColor),
                cursorColor: AppColors.mainColor,
                maxLines: 3,
                minLines: 1,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  hintText: 'Share your thoughts...',
                  hintStyle: TextStyle(color: Colors.grey[600]),
                  border: InputBorder.none,
                  suffixIcon: IconButton(
                    icon: const Icon(
                      Icons.send_rounded,
                      color: AppColors.mainColor,
                      size: 26,
                    ),
                    onPressed: controller.addNewComment,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
