//cart_wishlist_provider.dart

import 'package:flutter/material.dart';

class CartWishlistProvider with ChangeNotifier {
  List<Map<String, dynamic>> _cart = [];

  List<Map<String, dynamic>> get cart => _cart;

  // Method to add an item to the cart with an optional 'fromWishlist' parameter
  void addToCart(Map<String, dynamic> medicine, int quantity, {bool fromWishlist = false}) {
    // Check if the item already exists in the cart
    bool itemExists = _cart.any((item) => item['medicine']['name'] == medicine['name']);

    if (fromWishlist) {
      print("Adding item from wishlist: ${medicine['name']}");
      // You can add additional behavior here to differentiate when an item is added from the wishlist
    }

    if (itemExists) {
      // Update the quantity of the existing item
      for (var item in _cart) {
        if (item['medicine']['name'] == medicine['name']) {
          item['quantity'] += quantity;
        }
      }
    } else {
      // Add new item to the cart
      _cart.add({
        'medicine': medicine,
        'quantity': quantity,
      });
    }

    notifyListeners();
  }

  // Method to remove an item from the cart
  void removeFromCart(Map<String, dynamic> medicine) {
    _cart.removeWhere((item) => item['medicine']['name'] == medicine['name']);
    notifyListeners();
  }
}