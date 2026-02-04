import 'package:flutter/material.dart';
import '../../models/product/product.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _cart = [];

  List<Product> get cart => List.unmodifiable(_cart);

  bool isInCart(int productId) {
    return _cart.any((p) => p.id == productId);
  }

  void addToCart(Product product) {
    if (!isInCart(product.id)) {
      _cart.add(product);
      notifyListeners();
    }
  }

  void removeFromCart(int productId) {
    _cart.removeWhere((p) => p.id == productId);
    notifyListeners();
  }
}
