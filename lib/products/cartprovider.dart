// lib/providers/cart_provider.dart
import 'package:flutter/material.dart';
import 'package:mypuma/products/productdetailpage.dart';

class CartItem {
  final String productId; // Used to identify unique products
  final String name;
  final String image;
  final String color;
  final String size;
  final double price;
  int quantity;

  CartItem({
    required this.productId,
    required this.name,
    required this.image,
    required this.color,
    required this.size,
    required this.price,
    this.quantity = 1,
  });
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  double get subtotal {
    return _items.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  void addItem(Product product, String size, int colorIndex) {
    final colorName = product.colors[colorIndex];
    final imageUrl = product.colorImages[colorName] ??
        (product.imageUrls.isNotEmpty ? product.imageUrls.first : "");

    // Clean the price string (e.g., "₹3,686.00" -> 3686.00)
    final priceString = product.price.replaceAll(RegExp(r'[₹,]'), '');
    final priceDouble = double.tryParse(priceString) ?? 0.0;

    // Check if item (same product, color, and size) is already in cart
    int existingIndex = _items.indexWhere((item) =>
    item.productId == product.id &&
        item.size == size &&
        item.color == colorName);

    if (existingIndex != -1) {
      // If it exists, just increase quantity
      _items[existingIndex].quantity++;
    } else {
      // If not, add new CartItem
      _items.add(
        CartItem(
          productId: product.id,
          name: product.name,
          image: imageUrl, // Using the selected color image
          color: colorName,
          size: size,
          price: priceDouble,
        ),
      );
    }
    // Notify all listeners (like CartPage) that the cart has changed
    notifyListeners();
  }

  void updateQuantity(CartItem item, int delta) {
    int itemIndex = _items.indexOf(item);
    if (itemIndex != -1) {
      _items[itemIndex].quantity += delta;
      // Don't let quantity go below 1
      if (_items[itemIndex].quantity < 1) {
        _items[itemIndex].quantity = 1;
      }
      notifyListeners();
    }
  }

  void removeItem(CartItem item) {
    _items.remove(item);
    notifyListeners();
  }
}