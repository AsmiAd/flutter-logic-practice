class Product {
  final int id;
  final String name;
  final double price;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.quantity = 1,
  });

  Product copy() {
    return Product(id: id, name: name, price: price, quantity: quantity);
  }
}
