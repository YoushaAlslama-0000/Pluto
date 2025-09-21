import 'package:get/get.dart';
import 'package:pluto_app/data/repository/games_repository.dart';
import 'package:pluto_app/ui/views/game_view/game_controller.dart';
import 'package:pluto_app/ui/views/main_view/favorite_view/favorite_controller.dart';

class GameViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GamesRepository());

    Get.lazyPut(() => FavoritesController());
    Get.lazyPut(() => GameController(gameId: Get.arguments as int? ?? 0));
  }
}
