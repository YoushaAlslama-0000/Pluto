import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';
import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_game_rate.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_second_game_card.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_see_all.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_loading_widget.dart';
import 'package:pluto_app/ui/shared/custom_widgets/custom_title.dart';
import 'package:pluto_app/ui/shared/utils.dart';
import 'package:pluto_app/ui/views/filter_view/filter_view.dart';
import 'package:pluto_app/ui/views/game_view/game_view.dart';
import 'package:pluto_app/ui/views/game_view/game_binding.dart';
import 'package:pluto_app/ui/views/games_by_categorey_view/games_by_categorey_view.dart';
import 'package:pluto_app/ui/views/main_view/favorite_view/favorite_controller.dart';
import 'package:pluto_app/ui/views/main_view/search_view/custom_second_section.dart';
import 'package:pluto_app/ui/views/main_view/search_view/search_controller.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  _SearchViewState createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final SearchController _searchController = Get.put(SearchController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Column(
        // Using Column to avoid ListView within ListView issues
        children: [
          _buildSearchBar(),
          Expanded(
            child: Obx(
              () => _searchController.isSearching.value
                  ? _buildSearchResults()
                  : _buildMainContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: screenWidth(10),
        horizontal: screenWidth(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController.searchQueryController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search...',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                suffixIcon: IconButton(
                  icon: Icon(Icons.mic, color: Colors.white),
                  onPressed: _searchController.startListening,
                ),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(
              top: screenWidth(40),
              start: screenWidth(40),
            ),
            child: InkWell(
              onTap: () => Get.to(
                () => FilterView(),
                duration: Duration(milliseconds: 500),
                transition: Transition.fadeIn,
              ),
              child: Container(
                width: screenWidth(9),
                height: screenWidth(9),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(110, 240, 3, 35),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.filter_alt_sharp,
                  color: AppColors.whiteColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return Obx(() {
      if (_searchController.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: AppColors.mainColor),
        );
      } else if (_searchController.searchResults.isEmpty) {
        return const Center(
          child: Text(
            "No results found",
            style: TextStyle(color: Colors.white),
          ),
        );
      } else {
        return ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          itemCount: _searchController.searchResults.length,
          itemBuilder: (context, index) {
            final result = _searchController.searchResults[index];
            if (result is String) {
              return CustomSecondSection(suggestion: result);
            } else if (result is MainGameModel) {
              return _buildGameCardWithHighlight(result);
            }
            return const SizedBox.shrink();
          },
        );
      }
    });
  }

  Widget _buildGameCardWithHighlight(MainGameModel game) {
    final query = _searchController.searchQueryController.text.toLowerCase();
    final title = game.title.toString();
    final lowerTitle = title.toLowerCase();
    final matchIndex = lowerTitle.indexOf(query);

    return InkWell(
      onTap: () {
        Get.lazyPut(() => FavoritesController());
        Get.to(
          () => const GameView(),
          arguments: game.id,
          binding: GameViewBinding(),
          duration: Duration(milliseconds: 500),
          transition: Transition.fadeIn,
        );
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth(20),
          vertical: screenWidth(100),
        ),
        child: Container(
          width: screenWidth(10),
          height: screenWidth(5),
          decoration: BoxDecoration(
            color: AppColors.secondBlackColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: screenWidth(6),
                  height: screenWidth(6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.mainColor,
                    image: DecorationImage(
                      image: NetworkImage(game.thumbnail.toString()),
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: screenWidth(30)),
                  child: SizedBox(
                    width: screenWidth(2),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                            children: <TextSpan>[
                              if (matchIndex == -1)
                                TextSpan(text: title)
                              else ...[
                                TextSpan(text: title.substring(0, matchIndex)),
                                TextSpan(
                                  text: title.substring(
                                    matchIndex,
                                    matchIndex + query.length,
                                  ),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.yellow,
                                  ), //  تلوين المطابقة
                                ),
                                TextSpan(
                                  text: title.substring(
                                    matchIndex + query.length,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(
                          width: screenWidth(100),
                          height: screenWidth(100),
                        ),
                        Text(
                          game.genre!,
                          style: TextStyle(color: AppColors.greyColor),
                        ),
                      ],
                    ),
                  ),
                ),
                Spacer(),
                CustomRate(
                  textSize: screenWidth(30),
                  iconSize: screenWidth(30),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCategoriesSection(),
          _buildCategoryGrid(),
          _buildForYouSection(),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth(50),
        vertical: screenWidth(40),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const CustomTitle(title: "Categories"),
          InkWell(
            onTap: _searchController.toggleCategoryExpansion,
            child: Obx(
              () => CustomSeeAll(
                icon: _searchController.areCategoriesExpanded.value
                    ? Icons.keyboard_arrow_down_sharp
                    : Icons.arrow_forward_ios_outlined,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid() {
    return Obx(
      () => AnimatedCrossFade(
        firstChild: _buildCategoryGridView(
          _searchController.categories.take(6).toList(),
        ),
        secondChild: _buildCategoryGridView(_searchController.categories),
        crossFadeState: _searchController.areCategoriesExpanded.value
            ? CrossFadeState.showSecond
            : CrossFadeState.showFirst,
        duration: const Duration(milliseconds: 300),
      ),
    );
  }

  Widget _buildCategoryGridView(List<String> categories) {
    return SizedBox(
      width: screenWidth(1),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 2.5,
        ),
        itemCount: categories.length,
        padding: EdgeInsets.symmetric(
          vertical: screenWidth(20),
          horizontal: screenWidth(20),
        ),
        itemBuilder: (BuildContext context, int index) {
          final category = categories[index];
          return InkWell(
            onTap: () {
              Get.to(
                () => GamesByCategoreyView(
                  gameList: _searchController.allGames
                      .where(
                        (element) =>
                            element.genre!.toLowerCase() ==
                            category.toLowerCase(),
                      )
                      .toList(),
                  titel: category,
                  pageindex: 2,
                ),
                transition: Transition.fade,
                duration: const Duration(milliseconds: 500),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.secondBlackColor,
              ),
              child: Center(
                child: Text(
                  category,
                  style: const TextStyle(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildForYouSection() {
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: screenWidth(30),
        top: screenWidth(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTitle(title: "For You"),
          Obx(() {
            if (_searchController.forYouGames.isEmpty) {
              return CustomShimer(
                height: screenHeight(0.6),
                width: screenWidth(1),
              );
            } else {
              return SizedBox(
                height: screenHeight(0.54),
                child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 1,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: _searchController.forYouGames.length,
                  itemBuilder: (context, index) {
                    final game = _searchController.forYouGames[index];
                    return InkWell(
                      onTap: () {
                        Get.to(
                          () => const GameView(),
                          arguments: game.id!,
                          binding: GameViewBinding(),
                        );
                      },
                      child: CustomSecondGameCard(
                        gameName: game.title.toString(),
                        imageLink: game.thumbnail.toString(),
                      ),
                    );
                  },
                ),
              );
            }
          }),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController
        .dispose(); // Dispose the controller when the widget is disposed
    super.dispose();
  }
}
