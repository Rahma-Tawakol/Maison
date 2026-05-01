import 'package:flutter/material.dart';

import '../data/products_data.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

// ChangeNotifier that holds cart and favorites state
// Change data --> call notifyListeners() --> UI rebuilds

class AppState extends ChangeNotifier {
  // Products & Search
  final List<Product> _allProducts = List.from(sampleProducts);
  String _searchQuery = '';
  String _selectedCategory = 'All';

  // Filters products by search + category
  List<Product> get filteredProducts {
    return _allProducts.where((p) {
      final matchesSearch =
          p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.category.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory =
          _selectedCategory == 'All' || p.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  void setSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // Cart
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);

  int get cartCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get cartTotal =>
      _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  void addToCart(Product product) {
    final index =
        _cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void incrementQuantity(String productId) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) _cartItems[index].quantity++;
    notifyListeners();
  }

  void decrementQuantity(String productId) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (_cartItems[index].quantity <= 1) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index].quantity--;
      }
    }
    notifyListeners();
  }

  bool isInCart(String productId) =>
      _cartItems.any((item) => item.product.id == productId);

  // Favorites (Add items to wishlist)
  List<Product> get favorites =>
      _allProducts.where((p) => p.isFavorite).toList();

  void toggleFavorite(String productId) {
    final index = _allProducts.indexWhere((p) => p.id == productId);
    if (index >= 0) {
      _allProducts[index].isFavorite = !_allProducts[index].isFavorite;
      notifyListeners();
    }
  }

  bool isFavorite(String productId) =>
      _allProducts.firstWhere((p) => p.id == productId).isFavorite;
}
