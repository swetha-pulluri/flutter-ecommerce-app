import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_provider.dart';
import 'checkout_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    final cartItems = cartProvider.cartItems;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        centerTitle: true,

        title: const Text("Cart", style: TextStyle(color: Colors.black)),
      ),

      body: cartItems.isEmpty
          ? const Center(
              child: Text("Your cart is empty", style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              itemCount: cartItems.length,

              itemBuilder: (context, index) {
                final item = cartItems[index];

                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Row(
                    children: [
                      // 🖼 IMAGE
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),

                        child: item["image"].startsWith("http")
                            ? Image.network(
                                item["image"],
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                              )
                            : Image.asset(
                                item["image"],
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                              ),
                      ),

                      const SizedBox(width: 10),

                      // 📝 INFO
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              item["name"],

                              style: const TextStyle(
                                fontWeight: FontWeight.w600,

                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              item["price"],

                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),

                      // ➖ 🔢 ➕
                      Row(
                        children: [
                          // ➖
                          IconButton(
                            icon: const Icon(Icons.remove),

                            onPressed: () {
                              cartProvider.decreaseQuantity(index);
                            },
                          ),

                          // 🔢 QUANTITY
                          Text(
                            item["quantity"].toString(),

                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),

                          // ➕
                          IconButton(
                            icon: const Icon(Icons.add),

                            onPressed: () {
                              cartProvider.increaseQuantity(index);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),

      // 💰 TOTAL
      bottomNavigationBar: cartItems.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(16),

              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      const Text("Total:", style: TextStyle(fontSize: 18)),

                      Text(
                        "\$${cartProvider.totalPrice.toStringAsFixed(2)}",

                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,

                      minimumSize: const Size(double.infinity, 50),
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(builder: (_) => const CheckoutPage()),
                      );
                    },

                    child: Text("Checkout (${cartItems.length} items)"),
                  ),
                ],
              ),
            ),
    );
  }
}
