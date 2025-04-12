import 'package:shared_preferences/shared_preferences.dart';

class USharedPreferencesServices {
  getInstance() async {
    SharedPreferences preferences;
    preferences = await SharedPreferences.getInstance();
    return preferences;
  }

  static Future<void> isUserSeen(bool seen) async {
    SharedPreferences preferences;
    preferences = await SharedPreferences.getInstance();
    preferences.setBool("isSeen", seen);
  }

  static Future<bool> isUserSeenValue() async {
    SharedPreferences preferences;
    preferences = await SharedPreferences.getInstance();
    final value = preferences.getBool("isSeen") ?? false;
    return value;
  }

  static Future<void> nameSet(String name) async {
    SharedPreferences preferences;
    preferences = await SharedPreferences.getInstance();
    preferences.setString("name", name);
  }

  static Future<String> nameGet() async {
    SharedPreferences preferences;
    preferences = await SharedPreferences.getInstance();
    final valueName = preferences.getString("name") ?? "No Name";
    print("User Name $valueName");
    return valueName;
  }

  // Use the bool value
}
