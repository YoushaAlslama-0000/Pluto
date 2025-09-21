import 'package:hive/hive.dart';
import 'package:pluto_app/data/utils/constants.dart';
import 'package:pluto_app/data/utils/hive/chat_history.dart';
import 'package:pluto_app/data/utils/hive/settings.dart';
import 'package:pluto_app/data/utils/hive/user_model.dart';

class Boxes {
  //get the chat history box
  static Box<ChatHistory> getChatHistory() =>
      Hive.box<ChatHistory>(Constants.chatHistoryBox);
  //get user box

  static Box<UserModel> getUser() => Hive.box<UserModel>(Constants.userBox);
  //get settings box

  static Box<Settings> getSittings() =>
      Hive.box<Settings>(Constants.settingsBox);
}
