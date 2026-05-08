import 'package:flutter/material.dart';

import 'api_service.dart';
import 'api_product_model.dart';

class ApiProductsPage extends StatefulWidget {
  const ApiProductsPage({super.key});

  @override
  State<ApiProductsPage> createState() => _ApiProductsPageState();
}

class _ApiProductsPageState extends State<ApiProductsPage> {
  late Future<List<ApiProduct>> futureProducts;

  @override
  void initState() {
    super.initState();

    futureProducts = ApiService.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("API Products"), centerTitle: true),

      body: FutureBuilder<List<ApiProduct>>(
        future: futureProducts,

        builder: (context, snapshot) {
          // ⏳ LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ ERROR
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          // 📦 DATA
          final products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,

            itemBuilder: (context, index) {
              final product = products[index];

              return Card(
                margin: const EdgeInsets.all(12),

                child: ListTile(
                  leading: Image.network(product.image, width: 50, height: 50),

                  title: Text(product.title),

                  subtitle: Text("\$${product.price}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
