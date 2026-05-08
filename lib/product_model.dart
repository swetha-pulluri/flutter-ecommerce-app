class Product {
  final int id;
  final String image;
  final String name;
  final String price;
  final String subtitle;
  final String category; // "all" or "spring"

  Product({
    required this.id,
    required this.image,
    required this.name,
    required this.price,
    required this.subtitle,
    required this.category,
  });
}
