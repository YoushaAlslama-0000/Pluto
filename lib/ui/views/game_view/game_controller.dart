// pluto_app/ui/views/game_view/game_view_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pluto_app/data/models/comment_model.dart';
import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:pluto_app/data/repository/games_repository.dart';
import 'package:pluto_app/data/repository/shared_prefrence_repository.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/views/main_view/favorite_view/favorite_controller.dart';
import 'package:url_launcher/url_launcher.dart';

class GameController extends GetxController {
  final int gameId;
  GameController({required this.gameId});

  final FavoritesController favoritesController =
      Get.find<FavoritesController>();
  final GamesRepository _gameRepositories = Get.find<GamesRepository>();

  var gameDetails = Rxn<MainGameModel>();
  var isLoading = true.obs;
  final RxBool isExpanded = false.obs;
  RxString errorMessage = ''.obs;
  final RxBool aboutGameExpanded = false.obs;
  final RxBool isFavorite = false.obs;
  final ScrollController scrollController = ScrollController();
  Box<MainGameModel> get _gamesBox => Hive.box<MainGameModel>('games');

  @override
  void onInit() {
    super.onInit();
    fetchGameDetails(gameId);
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void scrollToTop({bool animated = true}) {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> fetchGameDetails(int id) async {
    try {
      isLoading.value = true;
      isExpanded.value = false;
      gameDetails.value = await _gameRepositories.fetchGameDetails(id);
      isFavorite.value = isGameFavorite(id);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  List<MainGameModel> get familiarGames {
    final allGames = _gamesBox.values
        .where((g) => g.id != gameDetails.value?.id)
        .toList();
    if (allGames.length < 5) return allGames;
    return allGames.skip(5).take(5).toList();
  }

  List<MainGameModel> get otherGames {
    final allGames = _gamesBox.values
        .where((g) => g.id != gameDetails.value?.id)
        .toList();
    if (allGames.length < 15) return [];
    return allGames.skip(15).take(5).toList();
  }

  Future<void> launchGameUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> addGameToFavorite(MainGameModel gameToAdd) async {
    if (!isGameFavorite(gameToAdd.id!)) {
      await favoritesController.favoritesBox.add(gameToAdd);
      favoritesController.favoriteGames.add(gameToAdd);
      isFavorite.value = true;
      favoritesController.update();
      update();
      print('Game added to favorites: ${gameToAdd.title}');
    } else {
      print('Game is already in favorites: ${gameToAdd.title}');
    }
  }

  Future<void> removeGameFromFavorite(MainGameModel gameToRemove) async {
    if (isGameFavorite(gameToRemove.id!)) {
      final keyToRemove = favoritesController.favoritesBox.keys.firstWhere(
        (key) =>
            favoritesController.favoritesBox.get(key)?.id == gameToRemove.id,
        orElse: () => null,
      );
      if (keyToRemove != null) {
        await favoritesController.favoritesBox.delete(keyToRemove);
        favoritesController.favoriteGames.removeWhere(
          (element) => element.id == gameToRemove.id,
        );
        isFavorite.value = false;
        favoritesController.update();
        update();
        print('Game removed from favorites: ${gameToRemove.title}');
      }
    }
  }

  bool isGameFavorite(int gameId) {
    return favoritesController.favoriteGames.any((game) => game.id == gameId);
  }

  final RxList<Comment> dummyComments = <Comment>[
    Comment(
      username: 'User1',
      text:
          'Amazing game!,Vast and immersive world.Vast and immersive world.Vast and immersive world.',
      rating: 5.0,
      userImageUrl: 'https://i.pravatar.cc/150?u=user1',
    ),
    Comment(
      username: 'GamerX',
      text: 'Really enjoyed the gameplay.Vast and immersive world.',
      rating: 4.5,
      userImageUrl: 'https://i.pravatar.cc/150?u=gamerx',
    ),
    Comment(
      username: 'ProPlayer',
      text: 'Could be better in some aspects.Vast and immersive world.',
      rating: 3.0,
      userImageUrl: 'https://i.pravatar.cc/150?u=proplayer',
    ),
    Comment(
      username: 'LevelUp',
      text: 'Addictive!',
      rating: 5.0,
      userImageUrl: 'https://i.pravatar.cc/150?u=levelup',
    ),
    Comment(
      username: 'PixelMaster',
      text: 'Great graphics and story.',
      rating: 4.0,
      userImageUrl: 'https://i.pravatar.cc/150?u=pixelmaster',
    ),
    Comment(
      username: 'NoobKiller',
      text: 'A bit challenging for beginners.',
      rating: 2.5,
      userImageUrl: 'https://i.pravatar.cc/150?u=noobkiller',
    ),
  ].obs;

  final RxBool hasUserCommented = false.obs;
  RxDouble newUserRating = 0.0.obs;
  final TextEditingController newCommentController = TextEditingController();

  // --- THIS IS THE ONLY MODIFIED FUNCTION ---
  void addNewComment() {
    if (newCommentController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your comment.',
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
      );
      return;
    }
    if (newUserRating.value == 0) {
      Get.snackbar(
        'Error',
        'Please select a rating.',
        backgroundColor: AppColors.mainColor,
        colorText: AppColors.whiteColor,
      );
      return;
    }

    // 1. Get an instance of the repository.
    final prefs = SharedPrefrenceRepository();
    // 2. Get the saved profile image path.
    final userProfileImagePath = prefs.getProfileImagePath();

    // 3. Decide which image URL to use.
    // If the user has a custom image, use its path. Otherwise, use a default placeholder.
    final imageUrl = userProfileImagePath.isNotEmpty
        ? userProfileImagePath
        : 'https://www.gravatar.com/avatar/?d=mp'; // A common, neutral placeholder

    final newComment = Comment(
      username: prefs.getUserData().elementAt(0), // Get username
      text: newCommentController.text.trim(),
      rating: newUserRating.value,
      userImageUrl: imageUrl, // Use the determined image URL/path
    );

    dummyComments.insert(0, newComment);
    hasUserCommented.value = true;
    newUserRating.value = 0.0;
    newCommentController.clear();
    Get.back();
    Get.snackbar(
      'Success',
      'Your comment has been posted.',
      backgroundColor: AppColors.greenColor,
      colorText: AppColors.whiteColor,
    );
  }
}
