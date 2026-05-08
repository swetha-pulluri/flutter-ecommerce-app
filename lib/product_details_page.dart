import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_provider.dart';
import 'product_provider.dart';

class ProductDetailsPage extends StatefulWidget {
  final String image;
  final String name;
  final String price;
  final String description;
  final String material;

  const ProductDetailsPage({
    super.key,

    required this.image,
    required this.name,
    required this.price,
    required this.description,
    required this.material,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int quantity = 1;

  String selectedSize = "M";

  Color selectedColor = Colors.black;

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>().products;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      // 🔝 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text("DETAILS", style: TextStyle(color: Colors.black)),
      ),

      // 📦 BODY
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // 🖼 IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(20),

                child: Hero(
                  tag: widget.image,

                  child: widget.image.startsWith("http")
                      ? Image.network(
                          widget.image,
                          height: 250,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : Image.asset(
                          widget.image,
                          height: 250,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                ),
              ),

              const SizedBox(height: 20),

              // 🏷 NAME
              Text(
                widget.name,

                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              // 💰 PRICE
              Text(
                widget.price,

                style: const TextStyle(fontSize: 18, color: Colors.black54),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber),

                  const SizedBox(width: 4),

                  const Text(
                    "4.8",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(width: 8),

                  Text(
                    "(120 Reviews)",

                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 📄 DESCRIPTION TITLE
              const Text(
                "DESCRIPTION",

                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 10),

              // 📄 DESCRIPTION
              Text(widget.description),

              const SizedBox(height: 20),

              // 🧱 MATERIAL TITLE
              const Text(
                "MATERIAL",

                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 10),

              // 🧱 MATERIAL
              Text(widget.material),
              const SizedBox(height: 30),

              const Text(
                "YOU MAY ALSO LIKE",

                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                height: 220,

                child: ListView.builder(
                  scrollDirection: Axis.horizontal,

                  itemCount: products.length,

                  itemBuilder: (context, index) {
                    final product = products[index];

                    // ❌ DON'T SHOW SAME PRODUCT
                    if (product.title == widget.name) {
                      return const SizedBox();
                    }

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) => ProductDetailsPage(
                              image: product.image,

                              name: product.title,

                              price: "\$${product.price}",

                              description: product.description,

                              material: "Premium Quality",
                            ),
                          ),
                        );
                      },

                      child: Container(
                        width: 140,

                        margin: const EdgeInsets.only(right: 14),

                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,

                          borderRadius: BorderRadius.circular(20),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),

                              blurRadius: 8,

                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            // 🖼 IMAGE
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),

                              child: Image.network(
                                product.image,

                                height: 140,
                                width: double.infinity,

                                fit: BoxFit.cover,
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(10),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    product.title,

                                    maxLines: 1,

                                    overflow: TextOverflow.ellipsis,

                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  Text("\$${product.price}"),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                "SIZE",

                style: TextStyle(color: Colors.grey, letterSpacing: 1),
              ),

              const SizedBox(height: 10),

              Row(
                children: ["S", "M", "L", "XL"].map((size) {
                  final bool isSelected = selectedSize == size;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSize = size;
                      });
                    },

                    child: Container(
                      margin: const EdgeInsets.only(right: 10),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: isSelected ? Colors.black : Colors.white,

                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Text(
                        size,

                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 40),
              const Text(
                "QUANTITY",

                style: TextStyle(color: Colors.grey, letterSpacing: 1),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      if (quantity > 1) {
                        setState(() {
                          quantity--;
                        });
                      }
                    },

                    icon: const Icon(Icons.remove),
                  ),

                  Text(
                    quantity.toString(),

                    style: const TextStyle(fontSize: 18),
                  ),

                  IconButton(
                    onPressed: () {
                      setState(() {
                        quantity++;
                      });
                    },

                    icon: const Icon(Icons.add),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const Text(
                "COLOR",

                style: TextStyle(color: Colors.grey, letterSpacing: 1),
              ),

              const SizedBox(height: 10),

              Row(
                children: [Colors.black, Colors.blue, Colors.red].map((color) {
                  final bool isSelected = selectedColor == color;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedColor = color;
                      });
                    },

                    child: Container(
                      margin: const EdgeInsets.only(right: 10),

                      width: 32,
                      height: 32,

                      decoration: BoxDecoration(
                        color: color,

                        shape: BoxShape.circle,

                        border: isSelected
                            ? Border.all(color: Colors.white, width: 3)
                            : null,
                      ),
                    ),
                  );
                }).toList(),
              ),
              // 🛒 BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 50),
                ),

                onPressed: () {
                  context.read<CartProvider>().addItem({
                    "name": widget.name,
                    "price": widget.price,
                    "image": widget.image,
                    "quantity": 1,
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Added to cart")),
                  );
                },

                child: Text("ADD $quantity TO CART"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
