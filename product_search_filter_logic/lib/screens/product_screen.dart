import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/filter_dropdown.dart';
import '../widgets/product_card.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final TextEditingController searchController = TextEditingController();

  final List<Product> allProducts = const [
    Product(id: 1, name: "Laptop", category: "Electronics", price: 65000),
    Product(id: 2, name: "Mouse", category: "Electronics", price: 1200),
    Product(id: 3, name: "Keyboard", category: "Electronics", price: 2500),
    Product(id: 4, name: "Smart Watch", category: "Electronics", price: 12000),
    Product(id: 5, name: "T-Shirt", category: "Fashion", price: 1500),
    Product(id: 6, name: "Shoes", category: "Fashion", price: 3200),
    Product(id: 7, name: "Backpack", category: "Fashion", price: 2100),
    Product(id: 8, name: "Rice", category: "Grocery", price: 1800),
    Product(id: 9, name: "Coffee", category: "Grocery", price: 650),
    Product(id: 10, name: "Apple", category: "Grocery", price: 250),
  ];

  String search = "";
  String selectedCategory = "All";
  String selectedPrice = "All";
  bool ascending = true;

  List<Product> get filteredProducts {
    List<Product> products = List.from(allProducts);

    if (search.isNotEmpty) {
      products = products.where((product) {
        return product.name.toLowerCase().contains(search.toLowerCase());
      }).toList();
    }

    if (selectedCategory != "All") {
      products = products.where((product) {
        return product.category == selectedCategory;
      }).toList();
    }

    switch (selectedPrice) {
      case "Below Rs.1000":
        products = products.where((product) => product.price < 1000).toList();
        break;

      case "Rs.1000 - Rs.5000":
        products = products.where((product) {
          return product.price >= 1000 && product.price <= 5000;
        }).toList();
        break;

      case "Above Rs.5000":
        products = products.where((product) => product.price > 5000).toList();
        break;
    }

    products.sort(
      (a, b) =>
          ascending ? a.price.compareTo(b.price) : b.price.compareTo(a.price),
    );

    return products;
  }

  void resetFilters() {
    searchController.clear();

    setState(() {
      search = "";
      selectedCategory = "All";
      selectedPrice = "All";
      ascending = true;
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Search & Filter"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              "Product Search",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 4),

            const Text(
              "Search, filter and sort products",
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: search.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchController.clear();
                          setState(() {
                            search = "";
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  search = value;
                });
              },
            ),

            const SizedBox(height: 20),

            FilterDropdown(
              label: "Category",
              value: selectedCategory,
              items: const ["All", "Electronics", "Fashion", "Grocery"],
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            FilterDropdown(
              label: "Price Range",
              value: selectedPrice,
              items: const [
                "All",
                "Below Rs.1000",
                "Rs.1000 - Rs.5000",
                "Above Rs.5000",
              ],
              onChanged: (value) {
                setState(() {
                  selectedPrice = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<bool>(
              value: ascending,
              decoration: InputDecoration(
                labelText: "Sort by Price",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: const [
                DropdownMenuItem(value: true, child: Text("Low → High")),
                DropdownMenuItem(value: false, child: Text("High → Low")),
              ],
              onChanged: (value) {
                setState(() {
                  ascending = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: resetFilters,
                icon: const Icon(Icons.refresh),
                label: const Text("Reset Filters"),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.inventory_2, color: Colors.blue),
                  const SizedBox(width: 10),
                  Text(
                    "Showing ${filteredProducts.length} Product${filteredProducts.length == 1 ? "" : "s"}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            if (filteredProducts.isEmpty)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 60),
                child: const Column(
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 80,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 16),
                    Text(
                      "No Products Found",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Try changing your search or filters.",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              )
            else
              ...filteredProducts.map(
                (product) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) {
                          return AlertDialog(
                            title: Text(product.name),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.category),
                                    const SizedBox(width: 8),
                                    Text(product.category),
                                  ],
                                ),

                                const SizedBox(height: 12),

                                Row(
                                  children: [
                                    const Icon(Icons.currency_rupee),
                                    const SizedBox(width: 8),
                                    Text(product.price.toStringAsFixed(0)),
                                  ],
                                ),

                                const SizedBox(height: 12),

                                Row(
                                  children: [
                                    const Icon(Icons.tag),
                                    const SizedBox(width: 8),
                                    Text("Product ID: ${product.id}"),
                                  ],
                                ),
                              ],
                            ),
                            actions: [
                              FilledButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text("Close"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: ProductCard(product: product),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
