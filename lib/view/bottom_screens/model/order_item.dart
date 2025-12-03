class OrderItem {
  final String image;
  final String name;
  final String serving; // e.g. "10 Person"
  final int quantity;
  final double price;

  OrderItem({
    required this.image,
    required this.name,
    required this.serving,
    required this.quantity,
    required this.price,
  });
}