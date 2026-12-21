import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../database/models/verse.dart';

class FavoritesProvider extends ChangeNotifier {
  List<Verse> _favorites = [];
  bool _isLoading = false;

  List<Verse> get favorites => _favorites;
  bool get isLoading => _isLoading;

  // Load all favorites from database
  Future<void> loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    _favorites = await DatabaseHelper.instance.getFavorites();

    _isLoading = false;
    notifyListeners();
  }

  // Check if a specific verse ID is in favorites
  bool isFavorite(int verseId) {
    return _favorites.any((verse) => verse.id == verseId);
  }

  // Toggle favorite status of a verse
  Future<void> toggleFavorite(Verse verse) async {
    final alreadyFavorite = isFavorite(verse.id);

    if (alreadyFavorite) {
      await DatabaseHelper.instance.removeFavorite(verse.id);
      _favorites.removeWhere((v) => v.id == verse.id);
    } else {
      await DatabaseHelper.instance.addFavorite(verse.id);
      _favorites.add(verse);
    }

    notifyListeners();
  }

  // Explicitly remove a favorite by ID (useful on Saved screen)
  Future<void> removeFavorite(int verseId) async {
    await DatabaseHelper.instance.removeFavorite(verseId);
    _favorites.removeWhere((v) => v.id == verseId);
    notifyListeners();
  }
}
