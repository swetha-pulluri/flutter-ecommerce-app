import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cart_provider.dart';
import 'order_success_page.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();

  final TextEditingController addressController = TextEditingController();

  final TextEditingController cityController = TextEditingController();

  String paymentMethod = "COD";

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    final subtotal = cartProvider.totalPrice;

    const deliveryFee = 5.0;

    final total = subtotal + deliveryFee;

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // 📦 ORDER SUMMARY
            const Text(
              "ORDER SUMMARY",

              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                const Text("Subtotal"),

                Text("\$${subtotal.toStringAsFixed(2)}"),
              ],
            ),

            const SizedBox(height: 10),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [Text("Delivery Fee"), Text("\$5.00")],
            ),

            const Divider(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                const Text(
                  "TOTAL",

                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                Text(
                  "\$${total.toStringAsFixed(2)}",

                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // 🚚 SHIPPING
            const Text(
              "SHIPPING ADDRESS",

              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: nameController,

              decoration: const InputDecoration(labelText: "Full Name"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: phoneController,

              decoration: const InputDecoration(labelText: "Phone Number"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: addressController,

              decoration: const InputDecoration(labelText: "Address"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: cityController,

              decoration: const InputDecoration(labelText: "City"),
            ),

            const SizedBox(height: 30),

            // 💳 PAYMENT
            const Text(
              "PAYMENT METHOD",

              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
            ),

            RadioListTile(
              title: const Text("Cash on Delivery"),

              value: "COD",

              groupValue: paymentMethod,

              onChanged: (value) {
                setState(() {
                  paymentMethod = value!;
                });
              },
            ),

            RadioListTile(
              title: const Text("Credit/Debit Card"),

              value: "CARD",

              groupValue: paymentMethod,

              onChanged: (value) {
                setState(() {
                  paymentMethod = value!;
                });
              },
            ),

            RadioListTile(
              title: const Text("UPI"),

              value: "UPI",

              groupValue: paymentMethod,

              onChanged: (value) {
                setState(() {
                  paymentMethod = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            // 🛒 PLACE ORDER
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
              ),

              onPressed: () {
                Navigator.pushReplacement(
                  context,

                  MaterialPageRoute(builder: (_) => const OrderSuccessPage()),
                );
              },

              child: const Text("PLACE ORDER"),
            ),
          ],
        ),
      ),
    );
  }
}
