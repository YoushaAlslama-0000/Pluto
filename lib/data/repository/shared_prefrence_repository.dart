// pluto_app/core/data/repository/shared_prefrence_repository.dart
// ignore_for_file: non_constant_identifier_names

import 'package:pluto_app/data/enums/repository_data_type.dart';
import 'package:pluto_app/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefrenceRepository {
  SharedPreferences pref = prefs;

  // --- All Keys ---
  final String PRF_FIRST_LUN = "fisrt_lunch";
  final String PRF_IS_LOGGED = "is_logged";
  final String PREF_USER_DATA = 'user_data';
  final String PREF_GAMES_PLAYED_NUM = 'games_playes_num';
  final String PREF_VERIFICATION_CODE = 'verification_code';
  final String PREF_PROFILE_IMAGE_PATH = 'profile_image_path';

  void setProfileImagePath(String path) {
    setpreference(
      type: DataType.STRING,
      key: PREF_PROFILE_IMAGE_PATH,
      value: path,
    );
  }

  String getProfileImagePath() {
    if (pref.containsKey(PREF_PROFILE_IMAGE_PATH)) {
      return getpreference(PREF_PROFILE_IMAGE_PATH) ?? '';
    } else {
      return '';
    }
  }

  // --- UPDATED: A safer method to update only name and email ---
  void updateUserInfo({required String newName, required String newEmail}) {
    List<String> currentUserData = getUserData();
    // Ensure the list is long enough before trying to modify it.
    if (currentUserData.length >= 3) {
      // Check for at least 3 elements (name, email, password)
      currentUserData[0] = newName;
      currentUserData[1] = newEmail;
      // Re-save the updated list.
      setpreference(
        type: DataType.LISTSTRING,
        key: PREF_USER_DATA,
        value: currentUserData,
      );
    }
  }

  // This is used for initial signup
  void setUserData(List<String> value) {
    setpreference(type: DataType.LISTSTRING, key: PREF_USER_DATA, value: value);
  }

  List<String> getUserData() {
    if (pref.containsKey(PREF_USER_DATA)) {
      // Safely cast to List<String>
      return pref.getStringList(PREF_USER_DATA) ?? [];
    } else {
      return [];
    }
  }

  void setFirstLunch(bool value) {
    setpreference(type: DataType.BOOL, key: PRF_FIRST_LUN, value: value);
  }

  bool getFirstLunch() {
    if (pref.containsKey(PRF_FIRST_LUN)) {
      return getpreference(PRF_FIRST_LUN);
    } else {
      return true;
    }
  }

  void setIsLogged(bool value) {
    setpreference(type: DataType.BOOL, key: PRF_IS_LOGGED, value: value);
  }

  bool getIsLoged() {
    if (pref.containsKey(PRF_IS_LOGGED)) {
      return getpreference(PRF_IS_LOGGED);
    } else {
      return false;
    }
  }

  void setGamesPlayedNum(int value) {
    int clac = getGamesPlayedNum() + value;
    setpreference(type: DataType.INT, key: PREF_GAMES_PLAYED_NUM, value: clac);
  }

  int getGamesPlayedNum() {
    if (pref.containsKey(PREF_GAMES_PLAYED_NUM)) {
      return getpreference(PREF_GAMES_PLAYED_NUM);
    } else {
      return 0;
    }
  }

  // Core set/get preference methods
  Future<void> setpreference({
    required DataType type,
    required String key,
    required dynamic value,
  }) async {
    switch (type) {
      case DataType.INT:
        await prefs.setInt(key, value);
        break;
      case DataType.STRING:
        await prefs.setString(key, value);
        break;
      case DataType.BOOL:
        await prefs.setBool(key, value);
        break;
      case DataType.DOUBLE:
        await prefs.setDouble(key, value);
        break;
      case DataType.LISTSTRING:
        await prefs.setStringList(key, value);
        break;
    }
  }

  dynamic getpreference(String key) {
    return pref.get(key);
  }
}
