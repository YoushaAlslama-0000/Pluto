import 'package:get/get.dart';
import 'package:pluto_app/ui/views/main_view/favorite_view/favorite_controller.dart';
import 'package:pluto_app/ui/views/main_view/home_view/home_controller.dart';
import 'package:pluto_app/ui/views/main_view/profile_view/profile_controller.dart';
import 'package:pluto_app/ui/views/main_view/search_view/search_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FavoritesController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => ProfileController());
    Get.lazyPut(() => SearchController());
  }
}
