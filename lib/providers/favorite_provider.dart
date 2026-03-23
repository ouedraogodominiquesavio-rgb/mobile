import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteProvider with ChangeNotifier {
  List<String> _favorites = [];

  List<String> get favorites => _favorites;

  FavoriteProvider() {
    loadFavorites();
  }

  void toggleFavorite(String id) async {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }

    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('favorites', _favorites);

    notifyListeners();
  }

  void loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    _favorites = prefs.getStringList('favorites') ?? [];
    notifyListeners();
  }

  bool isFavorite(String id) {
    return _favorites.contains(id);
  }
}