// splash_binding.dart
import 'package:get/get.dart';
import 'package:pluto_app/ui/views/splash-view/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
