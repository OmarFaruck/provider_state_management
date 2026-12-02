import 'package:flutter/material.dart';
import 'package:provider_state_management/models/product.dart';

class CartProvider extends ChangeNotifier {
  // Cart products and quantities
  final Map<int, int> _cartItems = {};

  // Search and category filter
  String _searchQuery = '';
  String _selectedCategory = 'All';

  Map<int, int> get cartItems => _cartItems;

  String get searchQuery => _searchQuery;

  String get selectedCategory => _selectedCategory;

  // Get total quantity of cart products
  int get totalItems {
    return _cartItems.values.fold(0, (sum, quantity) => sum + quantity);
  }

  // Calculate subtotal
  double get subtotal {
    double total = 0;

    for (var entry in _cartItems.entries) {
      final product = sampleProducts.firstWhere(
        (p) => p.id == entry.key,
      );

      total += product.price * entry.value;
    }

    return total;
  }

  // 10% discount if subtotal > 2000
  double get discount {
    return subtotal > 2000 ? subtotal * 0.10 : 0;
  }

  // Final total
  double get finalTotal {
    return subtotal - discount;
  }

  // Add to cart
  void addToCart(Product product) {
    _cartItems[product.id] =
        (_cartItems[product.id] ?? 0) + 1;

    notifyListeners();
  }

  // Increase quantity
  void increaseQuantity(int productId) {
    if (_cartItems.containsKey(productId)) {
      _cartItems[productId] =
          _cartItems[productId]! + 1;

      notifyListeners();
    }
  }

  // Decrease quantity
  void decreaseQuantity(int productId) {
    if (_cartItems.containsKey(productId)) {
      if (_cartItems[productId]! > 1) {
        _cartItems[productId] =
            _cartItems[productId]! - 1;
      } else {
        _cartItems.remove(productId);
      }

      notifyListeners();
    }
  }

  // Remove product
  void removeFromCart(int productId) {
    _cartItems.remove(productId);
    notifyListeners();
  }

  // Clear all cart products
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  // Search products
  void updateSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Category filter
  void updateCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // Filter products
  List<Product> get filteredProducts {
    return sampleProducts.where((product) {
      final matchesSearch = product.name
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());

      final matchesCategory =
          _selectedCategory == 'All' ||
          product.category == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }
}
