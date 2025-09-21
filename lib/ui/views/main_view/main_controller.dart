import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_app/data/repository/shared_prefrence_repository.dart';
import 'package:pluto_app/ui/views/main_view/favorite_view/favorite_view.dart';
import 'package:pluto_app/ui/views/main_view/home_view/home_view.dart';
import 'package:pluto_app/ui/views/main_view/profile_view/profile_view.dart';
import 'package:pluto_app/ui/views/main_view/search_view/search_view.dart';

class MainController extends GetxController {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  var cuurentIndex = 0.obs;
  void navToIndex(int index) {
    cuurentIndex.value = index;
  }

  void changePage(int index) {
    cuurentIndex.value = index;
  }

  List<Widget> pages = [
    HomeView(key: const ValueKey("HomeView")),
    FavoriteView(key: const ValueKey("FavoriteView")),
    const SearchView(key: ValueKey("SearchView")),
    ProfileView(key: const ValueKey("ProfileView")),
  ];
  Widget get currentView => pages[cuurentIndex.value];
  @override
  void onInit() {
    SharedPrefrenceRepository().setIsLogged(true);

    super.onInit();
  }
}
