import 'package:get/get.dart';
import 'package:pluto_app/ui/views/intro_view/intro_conroller.dart';

class IntroBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => IntroController());
  }
}
