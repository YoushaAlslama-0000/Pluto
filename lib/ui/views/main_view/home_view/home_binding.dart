import 'package:get/get.dart';
import 'package:pluto_app/ui/views/main_view/home_view/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
  }
}
