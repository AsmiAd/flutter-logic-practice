import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ShoppingCartScreen extends StatelessWidget {
  ShoppingCartScreen({super.key});

  final List<Product> products = [
    Product(
      name: 'Laptop',
      price: 3000,
      image:
          'https://cdn-dynmedia-1.microsoft.com/is/image/microsoftcorp/13-laptop-platinum-right-render-fy25:VP4-1260x795?fmt=png-alpha',
    ),
    Product(
      name: 'Mouse',
      price: 500,
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT15AdNVtwp_y7xDCjaYZu8ST7VQY5BMSEq5A&s',
    ),
    Product(
      name: 'Keyboard',
      price: 1000,
      image: 'https://m.media-amazon.com/images/I/71+p3Hx03dL._AC_SL1500_.jpg',
    ),
    Product(
      name: 'Headphone',
      price: 1500,
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQTAcfCCAGZg1YdHbwxv0Mw9pPTt-vobIMTmg&s',
    ),
    Product(
      name: 'Monitor',
      price: 2500,
      image:
          'https://images.philips.com/is/image/philipsconsumer/21cec03d9077402fbd67b2ac00fb9872?wid=700&hei=700&',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Text('Shopping Cart'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Badge(
              label: Text(provider.cartItems.length.toString()),
              child: const Icon(Icons.shopping_cart),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "Available Products",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 2,
            child: LayoutBuilder(
              builder: (context, constraints) {
                int crossAxisCount = 2;

                if (constraints.maxWidth > 900) {
                  crossAxisCount = 4;
                } else if (constraints.maxWidth > 600) {
                  crossAxisCount = 3;
                }
                return GridView.builder(
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (_, index) {
                    final product = products[index];

                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.network(product.image, height: 70),

                            Text(product.name, textAlign: TextAlign.center),

                            Text('Rs. ${product.price}'),

                            ElevatedButton(
                              onPressed: () {
                                provider.addProduct(product);
                              },
                              child: const Text('Add'),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          const Divider(),

          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "Cart Items",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            flex: 3,
            child: provider.cartItems.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_cart_outlined, size: 80),
                        SizedBox(height: 10),
                        Text("Your cart is empty"),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: provider.cartItems.length,
                    itemBuilder: (_, index) {
                      final item = provider.cartItems[index];

                      return Card(
                        elevation: 4,
                        margin: const EdgeInsets.all(10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  item.product.image,
                                  height: 80,
                                  width: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) {
                                    return const Icon(
                                      Icons.image_not_supported,
                                      size: 80,
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(width: 16),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.name,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Price: Rs. ${item.product.price}",
                                        ),
                                        Text("Quantity: ${item.quantity}"),
                                        Text(
                                          "Total: Rs. ${(item.product.price * item.quantity).toStringAsFixed(0)}",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          provider.decreaseQuantity(index);
                                        },
                                        icon: const Icon(Icons.remove_circle),
                                      ),

                                      Text(
                                        item.quantity.toString(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      IconButton(
                                        onPressed: () {
                                          provider.increaseQuantity(index);
                                        },
                                        icon: const Icon(Icons.add_circle),
                                      ),
                                    ],
                                  ),

                                  IconButton(
                                    onPressed: () {
                                      provider.removeProduct(index);
                                    },
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),

          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                summaryRow('Subtotal', provider.subtotal),
                summaryRow('Discount', provider.discount),

                const Divider(),

                summaryRow('Final Amount', provider.finalAmount),

                if (provider.discount > 0)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      '10% Discount Applied',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget summaryRow(String title, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(title), Text('Rs. ${value.toStringAsFixed(2)}')],
      ),
    );
  }
}
