// signup_binding.dart
import 'package:get/get.dart';
import 'package:pluto_app/ui/views/signup_view/signup_controller.dart';

class SignUpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignUpController>(() => SignUpController());
  }
}
