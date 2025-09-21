import 'package:get/get.dart';
import 'package:pluto_app/ui/views/edit_account_view/edit_account_controller.dart';
class EditAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditAccountController());

  }
}
