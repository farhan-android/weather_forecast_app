import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _recentSearchesKey = 'recent_searches';
  static const int _maxRecentSearches = 5;

  Future<List<String>> getRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_recentSearchesKey) ?? [];
  }

  Future<void> addRecentSearch(String cityName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> searches = prefs.getStringList(_recentSearchesKey) ?? [];

    // Agar city pehle se list mein hai to usay hata dein (dobara top pe daalne ke liye)
    searches.removeWhere((city) => city.toLowerCase() == cityName.toLowerCase());

    // Naye search ko sabse upar (start) mein daalein
    searches.insert(0, cityName);

    // Sirf latest 5 hi rakhein
    if (searches.length > _maxRecentSearches) {
      searches = searches.sublist(0, _maxRecentSearches);
    }

    await prefs.setStringList(_recentSearchesKey, searches);
  }
}