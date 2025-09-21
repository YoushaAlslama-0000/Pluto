// pluto_app/ui/views/game_view/sections/comment_card.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pluto_app/data/models/comment_model.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/views/game_view/sections/star_rating_display.dart';

class CommentCard extends StatelessWidget {
  final Comment comment;
  final bool isMini;

  const CommentCard({super.key, required this.comment, this.isMini = false});

  ImageProvider _getImageProvider() {
    final imageUrl = comment.userImageUrl;
    if (imageUrl!.startsWith('http')) {
      return NetworkImage(imageUrl);
    } else {
      return FileImage(File(imageUrl));
    }
  }

  @override
  Widget build(BuildContext context) {
    final double avatarSize = isMini ? 48 : 60;

    return Container(
      margin: isMini
          ? const EdgeInsets.symmetric(horizontal: 4)
          : const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: isMini
            ? Colors.transparent
            : AppColors.blackColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(16.0),
      ),
      // The main layout is a Column, aligning everything to the start (left).
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. The Header Row: Avatar, Username, and the trailing icon/widget.
          Row(
            crossAxisAlignment: CrossAxisAlignment
                .center, // Vertically center items in this row
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.0),
                child: Image(
                  image: _getImageProvider(),
                  width: avatarSize,
                  height: avatarSize,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: avatarSize,
                    height: avatarSize,
                    color: AppColors.mainColor,
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Expanded makes the username take up available space, pushing the icon to the end.
              Expanded(
                child: Text(
                  comment.username,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.whiteColor,
                    fontSize: isMini ? 15 : 16,
                  ),
                ),
              ),
              // The trailing widget is now conditional
              if (isMini)
                const Icon(
                  Icons.format_quote,
                  color: AppColors.mainColor,
                  size: 24,
                )
              else
                StarRatingDisplay(rating: comment.rating, size: 17),
            ],
          ),

          const SizedBox(
            height: 12,
          ), // Space between the header and the comment text.
          // 2. The Comment Text: As a direct child of the Column, it will always start from the far left.
          Text(
            comment.text,
            maxLines: isMini ? 2 : 100,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.whiteColor.withOpacity(0.8),
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
