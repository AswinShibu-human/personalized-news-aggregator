import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class PreferenceHelper {
  static const String favoriteKey = "favorites";

  static Future<List<Map<String, dynamic>>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> favorites =
        prefs.getStringList(favoriteKey) ?? [];

    return favorites
        .map((item) => jsonDecode(item) as Map<String, dynamic>)
        .toList();
  }

  static Future<void> saveFavorite(
      String title,
      String url,
      ) async {

    final prefs = await SharedPreferences.getInstance();

    List<String> favorites =
        prefs.getStringList(favoriteKey) ?? [];

    final data = jsonEncode({
      "title": title,
      "url": url,
    });

    bool exists = favorites.any((item) {
      final map = jsonDecode(item);
      return map["url"] == url;
    });

    if (!exists) {
      favorites.add(data);
      await prefs.setStringList(favoriteKey, favorites);
    }
  }

  static Future<void> removeFavorite(String url) async {

    final prefs = await SharedPreferences.getInstance();

    List<String> favorites =
        prefs.getStringList(favoriteKey) ?? [];

    favorites.removeWhere((item) {
      final map = jsonDecode(item);
      return map["url"] == url;
    });

    await prefs.setStringList(favoriteKey, favorites);
  }

  static Future<bool> isFavorite(String url) async {

    final prefs = await SharedPreferences.getInstance();

    List<String> favorites =
        prefs.getStringList(favoriteKey) ?? [];

    for (var item in favorites) {
      final map = jsonDecode(item);

      if (map["url"] == url) {
        return true;
      }
    }

    return false;
  }
}