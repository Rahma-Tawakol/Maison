import 'package:flutter/material.dart';

import '../data/products_data.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

// The central state management class for the application.
// Uses the `ChangeNotifier` pattern to notify UI widgets whenever data changes.
// UI widgets wrap themselves in `AnimatedBuilder` or `ListenableBuilder` to react to these changes.
class AppState extends ChangeNotifier {
  
  // --- PRODUCTS & SEARCH LOGIC ---
  
  // Initialized with sample data.
  final List<Product> _allProducts = List.from(sampleProducts);
  String _searchQuery = '';
  String _selectedCategory = 'All';

  // Returns a list of products that match the current search query and selected category.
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

  // Updates the search query and triggers a UI rebuild.
  void setSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Updates the selected category and triggers a UI rebuild.
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // --- CART MANAGEMENT ---
  
  // Internal list of items currently in the user's cart.
  final List<CartItem> _cartItems = [];

  // Returns an unmodifiable view of the cart items to prevent direct manipulation.
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);

  // Returns the total number of items in the cart.
  int get cartCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  // Returns the total price of all items in the cart.
  double get cartTotal =>
      _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  // Adds a product to the cart. If it already exists, increments the quantity.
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

  // Completely removes a specific product from the cart.
  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  // Increments the quantity of an existing item in the cart.
  void incrementQuantity(String productId) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) _cartItems[index].quantity++;
    notifyListeners();
  }

  // Decrements the quantity of an existing item. If quantity reaches 0, removes it.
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

  // Checks if a specific product is already in the cart.
  bool isInCart(String productId) =>
      _cartItems.any((item) => item.product.id == productId);

  // --- FAVORITES (WISHLIST) LOGIC ---
  
  // Returns a list of all products currently marked as favorites.
  List<Product> get favorites =>
      _allProducts.where((p) => p.isFavorite).toList();

  // Toggles the favorite status of a product.
  void toggleFavorite(String productId) {
    final index = _allProducts.indexWhere((p) => p.id == productId);
    if (index >= 0) {
      _allProducts[index].isFavorite = !_allProducts[index].isFavorite;
      notifyListeners();
    }
  }

  // Checks if a specific product is marked as a favorite.
  bool isFavorite(String productId) =>
      _allProducts.firstWhere((p) => p.id == productId).isFavorite;
}

