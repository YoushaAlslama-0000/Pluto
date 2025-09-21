import 'package:get/get.dart';
import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/views/games_by_categorey_view/games_by_categorey_view.dart';
import 'package:pluto_app/ui/views/main_view/home_view/home_controller.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class FilterViewController extends GetxController {
  var selectedCategories = List<bool>.filled(45, false).obs;
  var selectedAgeGroup = ''.obs;
  var selectedGender = ''.obs;
  var isClicked = false.obs;
  var minRating = ''.obs;
  var maxRating = ''.obs;

  // We need access to the full list of games from HomeController
  final HomeController _homeController = Get.find<HomeController>();

  List<String> categories = [
    "mmorpg",
    "shooter",
    "strategy",
    "moba",
    "racing",
    "sports",
    "social",
    "sandbox",
    "open-world",
    "survival",
    "pvp",
    "pve",
    "pixel",
    "voxel",
    "zombie",
    "tank",
    "space",
    "turn-based",
    "first-person",
    "third-Person",
    "top-down",
    "sailing",
    "side-scroller",
    "superhero",
    "permadeath",
    "card",
    "battle-royal",
    "mmo",
    "mmofps",
    "mmotps",
    "3d",
    "2d",
    "anime",
    "fantasy",
    "sci-fi",
    "fighting",
    "action-rpg",
    "action",
    "military",
    "martial-arts",
    "fight",
    "low-spec",
    "tower-defense",
    "horror",
    "mmorts",
  ];

  void toggleCategory(int index) {
    selectedCategories[index] = !selectedCategories[index];
  }

  // --- NEW: The core function to filter and navigate ---
  void applyFiltersAndShowResults() {
    // 1. Get the names of the selected categories.
    List<String> selectedCategoryNames = [];
    for (int i = 0; i < selectedCategories.length; i++) {
      if (selectedCategories[i]) {
        selectedCategoryNames.add(categories[i]);
      }
    }

    // 2. Check if at least one category is selected.
    if (selectedCategoryNames.isEmpty) {
      Get.snackbar(
        'No Selection',
        'Please select at least one category to see results.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.orangeColor,
        colorText: AppColors.whiteColor,
      );
      return; // Stop execution
    }

    // 3. Filter the full list of games.
    final List<MainGameModel> allGames = _homeController.allGames;
    final List<MainGameModel> filteredList = allGames.where((game) {
      // Check if the game's genre matches ANY of the selected categories.
      // We use .toLowerCase() to ensure case-insensitive matching.
      return selectedCategoryNames.contains(
        game.genre.toString().toLowerCase(),
      );
    }).toList();

    // 4. Navigate to the results page.
    Get.to(
      () => GamesByCategoreyView(
        gameList: filteredList,
        titel: 'Your', // Use a custom title
        pageindex: 0, // This index is not crucial here, can be 0
      ),
      transition: Transition.fadeIn,
    );
  }

  var query = ''.obs;
  var isListening = false.obs;
  final stt.SpeechToText speech = stt.SpeechToText();
  Future<void> startListening() async {
    /* ... same ... */
  }
  void stopListening() {
    /* ... same ... */
  }

  final List<String> ageGroups = ['4-17', '18-25', '26-40'];
  void setSelectedAgeGroup(String ageGroup) {
    selectedAgeGroup.value = ageGroup;
  }
}
