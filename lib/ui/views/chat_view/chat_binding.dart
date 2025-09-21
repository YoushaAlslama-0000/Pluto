import 'package:get/get.dart';
import 'package:pluto_app/ui/views/chat_view/chat_controller.dart';

class ChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatController());
  }
}
