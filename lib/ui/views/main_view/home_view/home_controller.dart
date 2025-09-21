import 'dart:convert';
import 'dart:math';
import 'package:hive/hive.dart';
import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:io';

class HomeController extends GetxController {
  RxList<MainGameModel> allGames = <MainGameModel>[].obs;
  RxBool isLoading = true.obs; // يبدأ بـ true لضمان ظهور التحميل
  RxnString errorMessage = RxnString();
  late Box<MainGameModel> _gameBox;
  final String lastUpdateKey = 'last_api_update';
  RxList<MainGameModel> recommendedGames = <MainGameModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    openGameBoxAndLoadData();
  }

  Future<void> openGameBoxAndLoadData() async {
    // نبدأ التحميل وisLoading بالفعل true
    errorMessage.value = null; // مسح أي رسائل خطأ سابقة

    try {
      _gameBox = await Hive.openBox<MainGameModel>('games');

      if (_gameBox.isEmpty) {
        // إذا كان الكاش فارغًا تمامًا، نذهب مباشرةً لجلب البيانات من الـ API
        await loadGamesFromApiAndCache();
      } else {
        // إذا كان الكاش يحتوي على بيانات، نعرضها أولاً
        allGames.value = _gameBox.values.toList();
        isLoading.value = false; // نوقف التحميل بعد تحميل الكاش
        loadRecommendedGames(); // حمل الألعاب الموصى بها

        // ثم نتحقق من الحاجة للتحديث في الخلفية
        final firstGame = _gameBox.values.firstOrNull;
        final lastUpdateMillis = firstGame?.lastUpdateMillis;
        final nowMillis = DateTime.now().millisecondsSinceEpoch;
        final oneDayInMillis = const Duration(days: 1).inMilliseconds;

        if (lastUpdateMillis == null ||
            (nowMillis - lastUpdateMillis) > oneDayInMillis) {
          if (await checkInternetConnection()) {
            // لا نغير isLoading هنا، لأن البيانات معروضة بالفعل من الكاش
            await loadGamesFromApiAndCache(updateUI: false); // تحديث صامت
          } else {
            errorMessage.value =
                'لا يوجد اتصال بالإنترنت، سيتم عرض البيانات المخزنة.';
          }
        }
      }
    } catch (e) {
      errorMessage.value = 'حدث خطأ أثناء فتح الصندوق أو تحميل البيانات: $e';
      isLoading.value = false; // في حالة وجود خطأ، أوقف التحميل
    }
  }

  // أضفنا متغير updateUI لتحديد ما إذا كان يجب تحديث مؤشر التحميل
  Future<void> loadGamesFromApiAndCache({bool updateUI = true}) async {
    if (updateUI) {
      isLoading.value = true; // فقط قم بتغييره إذا كنا نريد تحديث الواجهة
    }
    errorMessage.value = null;
    try {
      final response = await http.get(
        Uri.parse('https://www.freetogame.com/api/games'),
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        final List<MainGameModel> fetchedGames = data
            .map((json) => MainGameModel.fromJson(json))
            .toList();
        await _gameBox.clear();
        await _gameBox.addAll(fetchedGames);
        allGames.value = _gameBox.values
            .toList(); // تحديث قائمة الألعاب المعروضة
        loadRecommendedGames(); // تحديث الألعاب الموصى بها
      } else {
        errorMessage.value = 'فشل تحميل الألعاب من API: ${response.statusCode}';
      }
    } catch (e) {
      errorMessage.value = 'حدث خطأ أثناء تحميل الألعاب: $e';
    } finally {
      if (updateUI) {
        isLoading.value = false; // أوقف التحميل فقط إذا كنا قد بدأناه
      }
    }
  }

  Future<bool> checkInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  Future<void> refreshData() async {
    isLoading.value = true; // أظهر مؤشر التحميل عند التحديث اليدوي
    await loadGamesFromApiAndCache();
  }

  List<MainGameModel> sortGamesList() {
    RxList<MainGameModel> sortedGames = allGames;
    sortedGames.sort((a, b) {
      DateTime? dateA = a.releaseDate != null
          ? DateTime.parse(a.releaseDate!)
          : null;
      DateTime? dateB = b.releaseDate != null
          ? DateTime.parse(b.releaseDate!)
          : null;
      if (dateB == null && dateA == null) {
        return 0;
      } else if (dateB == null) {
        return -1;
      } else if (dateA == null) {
        return 1;
      } else {
        return dateB.compareTo(dateA);
      }
    });
    return sortedGames;
  }

  void loadRecommendedGames() {
    final random = Random();
    if (allGames.isNotEmpty) {
      final numberOfRecommendations = 6;
      final availableGames = List.from(allGames);
      recommendedGames.value = [];

      for (int i = 0; i < numberOfRecommendations; i++) {
        if (availableGames.isNotEmpty) {
          final randomIndex = random.nextInt(availableGames.length);
          recommendedGames.add(availableGames[randomIndex]);
          availableGames.removeAt(randomIndex);
        } else {
          break;
        }
      }
    }
  }
}
