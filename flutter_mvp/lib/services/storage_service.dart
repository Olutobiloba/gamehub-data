import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String keyProfile = 'user_profile';

  Future<void> saveProfileJson(Map<String, dynamic> json) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyProfile, jsonEncode(json));
  }

  Future<Map<String, dynamic>?> loadProfileJson() async {
    final prefs = await SharedPreferences.getInstance();
    final str = prefs.getString(keyProfile);
    if (str == null) return null;
    return jsonDecode(str) as Map<String, dynamic>;
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyProfile);
  }
}
