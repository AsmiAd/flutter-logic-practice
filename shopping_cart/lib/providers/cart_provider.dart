import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  void addProduct(Product product) {
    final index = _cartItems.indexWhere(
      (item) => item.product.name == product.name,
    );

    if (index != -1) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(CartItem(product: product));
    }

    notifyListeners();
  }

  void increaseQuantity(int index) {
    _cartItems[index].quantity++;
    notifyListeners();
  }

  void decreaseQuantity(int index) {
    if (_cartItems[index].quantity > 1) {
      _cartItems[index].quantity--;
    } else {
      _cartItems.removeAt(index);
    }

    notifyListeners();
  }

  void removeProduct(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  double get subtotal {
    return _cartItems.fold(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
  }

  double get discount {
    if (subtotal > 5000) {
      return subtotal * 0.10;
    }
    return 0;
  }

  double get finalAmount {
    return subtotal - discount;
  }
}
