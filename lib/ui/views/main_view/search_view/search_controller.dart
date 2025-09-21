import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:pluto_app/ui/views/game_view/game_view.dart';
import 'package:pluto_app/ui/views/game_view/game_binding.dart';
import 'package:pluto_app/ui/views/main_view/home_view/home_controller.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:fuzzywuzzy/fuzzywuzzy.dart';
import 'dart:async';

class SearchController extends GetxController {
  final HomeController _homeController = Get.find<HomeController>();
  final TextEditingController searchQueryController = TextEditingController();
  RxBool areCategoriesExpanded = false.obs;
  RxList<dynamic> searchResults = <dynamic>[].obs;
  RxBool isLoading = false.obs;
  RxBool isSearching = false.obs;
  RxBool isListening = false.obs;
  final stt.SpeechToText _speech = stt.SpeechToText();
  List<MainGameModel> allGames = <MainGameModel>[];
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
  RxList<MainGameModel> forYouGames = <MainGameModel>[].obs;
  Timer? _debounce;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
    searchQueryController.addListener(_onSearchChanged);
  }

  Future<void> _loadInitialData() async {
    allGames.addAll(_homeController.allGames);
    _loadForYouGames();
  }

  void _loadForYouGames() {
    //  Logic to get "For You" games -  replace with your actual logic
    //  For now, take a subset
    forYouGames.value = allGames.skip(340).take(27).toList();
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      final query = searchQueryController.text;
      if (query.isNotEmpty) {
        _performSearch(query);
        isSearching.value = true;
      } else {
        searchResults.clear();
        isSearching.value = false;
      }
    });
  }

  void _performSearch(String query) {
    isLoading.value = true;
    final normalizedQuery = query.toLowerCase().trim();
    final gameTitles = allGames
        .map((game) => game.title!.toLowerCase().trim())
        .toList();

    final results = extractTop(
      query: normalizedQuery,
      choices: gameTitles,
      limit: 10,
    );

    final resultTitles = results.map((e) => e.choice.toString()).toList();

    searchResults.value = allGames
        .where(
          (game) => resultTitles.any(
            (title) => title == game.title!.toLowerCase().trim(),
          ),
        )
        .toList();

    isLoading.value = false;
  }

  void showSearchResult(String query) {
    isLoading.value = true;
    final normalizedQuery = query.toLowerCase();
    searchResults.value = allGames
        .where((game) => game.title!.toLowerCase().contains(normalizedQuery))
        .toList();
    isLoading.value = false;
    isSearching.value = true;
  }

  void goToGameView(String gameTitle) {
    final game = allGames.firstWhere((game) => game.title == gameTitle);
    Get.to(
      () => const GameView(),
      arguments: game.id!,
      binding: GameViewBinding(),
    );
  }

  Future<void> startListening() async {
    if (await _speech.initialize()) {
      isListening.value = true;
      _speech.listen(
        onResult: (val) {
          searchQueryController.text = val.recognizedWords;
        },
        onSoundLevelChange: (level) {
          print("Sound level $level");
        },
        listenFor: const Duration(seconds: 10),
      );
    }
  }

  void stopListening() {
    _speech.stop();
    isListening.value = false;
  }

  void toggleCategoryExpansion() {
    areCategoriesExpanded.value = !areCategoriesExpanded.value;
  }

  @override
  void onClose() {
    _debounce?.cancel();
    searchQueryController.dispose();
    _speech.cancel();
    super.onClose();
  }
}
