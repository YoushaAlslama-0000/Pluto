import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/main_view/search_view/search_controller.dart';

class CustomSecondSection extends StatelessWidget {
  final String suggestion;

  const CustomSecondSection({super.key, required this.suggestion});

  @override
  Widget build(BuildContext context) {
    final SearchController controller = Get.find<SearchController>();
    final matchIndex = suggestion.toLowerCase().indexOf(
      controller.searchQueryController.text.toLowerCase(),
    );

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth(30),
        vertical: screenWidth(50),
      ),
      child: InkWell(
        onTap: () {
          controller.goToGameView(suggestion);
        },
        child: RichText(
          text: TextSpan(
            children: [
              if (matchIndex != -1)
                TextSpan(
                  text: suggestion.substring(0, matchIndex),
                  style: const TextStyle(color: Colors.white54, fontSize: 16),
                ),
              if (matchIndex != -1)
                TextSpan(
                  text: suggestion.substring(
                    matchIndex,
                    matchIndex + controller.searchQueryController.text.length,
                  ),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              TextSpan(
                text: matchIndex != -1
                    ? suggestion.substring(
                        matchIndex +
                            controller.searchQueryController.text.length,
                      )
                    : suggestion,
                style: const TextStyle(color: Colors.white54, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
