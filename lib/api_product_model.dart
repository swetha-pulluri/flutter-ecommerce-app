class ApiProduct {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image;
  final String category;
  final double rating;

  ApiProduct({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
    required this.rating,
  });

  factory ApiProduct.fromJson(Map<String, dynamic> json) {
    return ApiProduct(
      id: json["id"],

      title: json["title"],

      price: (json["price"] as num).toDouble(),

      description: json["description"],

      image: json["image"],
      category: json["category"],

      rating: (json["rating"]["rate"] as num).toDouble(),
    );
  }
}
