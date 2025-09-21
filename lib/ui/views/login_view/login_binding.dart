import 'package:get/get.dart';
import 'package:pluto_app/ui/views/login_view/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
  }
}
