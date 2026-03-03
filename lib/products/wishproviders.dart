import 'package:flutter/material.dart';
import 'package:mypuma/products/productdetailpage.dart';
import 'package:mypuma/products/pumaxfenty.dart'; // Import your Product model

class WishlistProvider extends ChangeNotifier {
  // Stores the full Product object, using its ID as the key for
  // fast lookups and to prevent duplicates.
  final Map<String, Product> _items = {};

  // Public getter to return the favorited items as a List
  List<Product> get items => _items.values.toList();

  // Public getter for the count
  int get itemCount => _items.length;

  // Checks if a product (by its ID) is already in the wishlist
  bool isFavorite(String productId) {
    return _items.containsKey(productId);
  }

  // Toggles a product in the wishlist
  // NOTE: It now takes the *entire* Product object, not just the ID
  void toggleWishlist(Product product) {
    if (_items.containsKey(product.id)) {
      // If it exists, remove it
      _items.remove(product.id);
    } else {
      // If not, add it
      _items[product.id] = product;
    }
    // Notify all listeners (like AccountPage and WishlistPage)
    notifyListeners();
  }

  // A simple 'remove' function, just in case
  void removeProduct(Product product) {
    if (_items.containsKey(product.id)) {
      _items.remove(product.id);
      notifyListeners();
    }
  }
}
class FilterProvider extends ChangeNotifier {
  String _selected = 'ALL';
  String get selected => _selected;

  void select(String f) {
    _selected = f;
    notifyListeners();
  }
}