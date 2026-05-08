import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'wishlist_provider.dart';
import 'product_model.dart';

class WishlistPage extends StatelessWidget {
  final List<Product> allProducts;

  const WishlistPage({super.key, required this.allProducts});

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = context.watch<WishlistProvider>();

    final favoriteProducts = allProducts
        .where((product) => wishlistProvider.favoriteIds.contains(product.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Wishlist"), centerTitle: true),

      body: favoriteProducts.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
              itemCount: favoriteProducts.length,

              itemBuilder: (context, index) {
                final product = favoriteProducts[index];

                return ListTile(
                  leading: Image.asset(
                    product.image,
                    width: 50,
                    fit: BoxFit.cover,
                  ),

                  title: Text(product.name),

                  subtitle: Text(product.price),
                );
              },
            ),
    );
  }
}
