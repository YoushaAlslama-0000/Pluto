import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:get/get.dart';
import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:pluto_app/data/repository/shared_prefrence_repository.dart';
import 'package:pluto_app/ui/views/main_view/favorite_view/favorite_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pluto_app/ui/views/splash-view/splash_view.dart';
import 'package:pluto_app/ui/shared/colors.dart';

late SharedPreferences prefs;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //! إخفاء شريط الحالة وشريط التنقل لعرض التطبيق بوضع ملء الشاشة
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  await Hive.initFlutter();
  prefs = await SharedPreferences.getInstance();

  Get.lazyPut(() => FavoritesController());
  Get.lazyPut(() => SharedPrefrenceRepository());

  Hive.registerAdapter(MainGameModelAdapter());
  Hive.registerAdapter(ScreenshotsAdapter());
  Hive.registerAdapter(MinimumSystemRequirementsAdapter());

  await Hive.openBox<MainGameModel>('favorites');

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'pluto_app',
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.transparentColor,
          elevation: 0,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: SplashView(),
    );
  }
}
