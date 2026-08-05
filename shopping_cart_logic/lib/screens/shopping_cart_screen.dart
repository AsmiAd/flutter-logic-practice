import 'package:flutter/material.dart';
import '../data/dummy_products.dart';
import '../models/product.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/cart_summary_card.dart';
import '../widgets/product_card.dart';

class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({super.key});

  @override
  State<ShoppingCartScreen> createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<ShoppingCartScreen> {
  final List<Product> _cart = [];

  void addProduct(Product product) {
    setState(() {
      final index = _cart.indexWhere((item) => item.id == product.id);

      if (index != -1) {
        _cart[index].quantity++;
      } else {
        _cart.add(product.copy());
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${product.name} added to cart"),
        duration: const Duration(milliseconds: 700),
      ),
    );
  }

  void increaseQuantity(Product product) {
    setState(() {
      product.quantity++;
    });
  }

  void decreaseQuantity(Product product) {
    if (product.quantity == 1) return;

    setState(() {
      product.quantity--;
    });
  }

  void removeProduct(Product product) {
    setState(() {
      _cart.remove(product);
    });
  }

  double get subtotal {
    return _cart.fold(0, (sum, item) => sum + item.price * item.quantity);
  }

  double get discount {
    if (subtotal > 5000) {
      return subtotal * 0.10;
    }
    return 0;
  }

  double get finalAmount => subtotal - discount;

  int get totalItems {
    return _cart.fold(0, (sum, item) => sum + item.quantity);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Shopping Cart"), centerTitle: true),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Available Products",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),

          SizedBox(
            height: 210,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: dummyProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: dummyProducts[index],
                  onAdd: () {
                    addProduct(dummyProducts[index]);
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: _cart.isEmpty
                ? const Center(
                    child: Text(
                      "🛒 Your cart is empty",
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemCount: _cart.length,
                    itemBuilder: (context, index) {
                      final product = _cart[index];

                      return CartItemCard(
                        product: product,
                        onIncrease: () => increaseQuantity(product),
                        onDecrease: () => decreaseQuantity(product),
                        onDelete: () => removeProduct(product),
                      );
                    },
                  ),
          ),

          CartSummaryCard(
            totalItems: totalItems,
            subtotal: subtotal,
            discount: discount,
            finalAmount: finalAmount,
          ),
        ],
      ),
    );
  }
}
