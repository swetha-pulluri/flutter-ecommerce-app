import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WishlistProvider extends ChangeNotifier {
  WishlistProvider() {
    loadWishlist();
  }
  final List<int> _favoriteIds = [];

  List<int> get favoriteIds => _favoriteIds;
  // 💾 SAVE WISHLIST
  Future<void> saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();

    String encodedData = jsonEncode(_favoriteIds);

    await prefs.setString("wishlist_items", encodedData);
  }

  // 📂 LOAD WISHLIST
  Future<void> loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();

    String? data = prefs.getString("wishlist_items");

    if (data != null) {
      List decodedData = jsonDecode(data);

      _favoriteIds.clear();

      _favoriteIds.addAll(decodedData.map((id) => id as int));

      notifyListeners();
    }
  }

  // ❤️ TOGGLE FAVORITE
  void toggleFavorite(int id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    saveWishlist();
    notifyListeners();
  }

  // ✅ CHECK FAVORITE
  bool isFavorite(int id) {
    return _favoriteIds.contains(id);
  }
}
