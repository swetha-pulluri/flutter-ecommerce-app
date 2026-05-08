import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CartProvider extends ChangeNotifier {
  CartProvider() {
    loadCart();
  }
  // 📦 CART ITEMS
  final List<Map<String, dynamic>> _cartItems = [];

  // 👀 GET CART ITEMS
  List<Map<String, dynamic>> get cartItems => _cartItems;
  // 💾 SAVE CART
  Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();

    String encodedData = jsonEncode(_cartItems);

    await prefs.setString("cart_items", encodedData);
  }

  // 📂 LOAD CART
  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();

    String? data = prefs.getString("cart_items");

    if (data != null) {
      List decodedData = jsonDecode(data);

      _cartItems.clear();

      _cartItems.addAll(
        decodedData.map((item) => Map<String, dynamic>.from(item)),
      );

      notifyListeners();
    }
  }

  // ➕ ADD ITEM
  void addItem(Map<String, dynamic> product) {
    // 🔍 Check if item already exists
    int existingIndex = _cartItems.indexWhere(
      (item) => item["name"] == product["name"],
    );

    // ✅ Already exists → increase quantity
    if (existingIndex != -1) {
      _cartItems[existingIndex]["quantity"]++;
    } else {
      // ✅ New item
      product["quantity"] = 1;

      _cartItems.add(product);
    }
    saveCart();
    notifyListeners();
  }

  // ❌ REMOVE ITEM
  void removeItem(int index) {
    _cartItems.removeAt(index);
    saveCart();
    notifyListeners();
  }

  // ➕ INCREASE QUANTITY
  void increaseQuantity(int index) {
    _cartItems[index]["quantity"]++;
    saveCart();
    notifyListeners();
  }

  // ➖ DECREASE QUANTITY
  void decreaseQuantity(int index) {
    if (_cartItems[index]["quantity"] > 1) {
      _cartItems[index]["quantity"]--;
    } else {
      _cartItems.removeAt(index);
    }
    saveCart();
    notifyListeners();
  }

  // 🔢 CART COUNT
  int get itemCount => _cartItems.length;

  // 💰 TOTAL PRICE
  double get totalPrice {
    double total = 0;

    for (var item in _cartItems) {
      String price = item["price"].replaceAll("\$", "");

      total += double.parse(price) * item["quantity"];
    }

    return total;
  }
}
