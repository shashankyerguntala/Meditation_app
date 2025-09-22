import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  static const hasSeenWelcome = 'hasSeen';

  static Future<void> setHasSeenWelcome(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(hasSeenWelcome, value);
  }

  static Future<bool> getHasSeenWelcome() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(hasSeenWelcome) ?? false;
  }

  static Future<void> saveUid(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('User_Uid', uid);
  }
}
