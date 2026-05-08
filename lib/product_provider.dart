import 'package:flutter/material.dart';

import 'api_product_model.dart';
import 'api_service.dart';

class ProductProvider extends ChangeNotifier {
  // 📦 PRODUCTS
  List<ApiProduct> _products = [];

  List<ApiProduct> get products => _products;

  // ⏳ LOADING
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // ❌ ERROR
  String _error = "";

  String get error => _error;

  // 🚀 FETCH PRODUCTS
  Future<void> fetchProducts() async {
    try {
      _isLoading = true;

      notifyListeners();

      _products = await ApiService.fetchProducts();

      _error = "";
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;

    notifyListeners();
  }
}
