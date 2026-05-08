import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'product_details_page.dart';
import 'cart_page.dart';
import 'cart_provider.dart';
import 'wishlist_page.dart';
import 'wishlist_provider.dart';
import 'api_product_model.dart';
import 'product_provider.dart';
import 'package:shimmer/shimmer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isSearching = false;
  String searchQuery = "";
  List<String> searchSuggestions = [];
  String selectedCategory = "all";
  String selectedSort = "default";

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ProductProvider>().fetchProducts();
    });
  }

  // 🔘 TAB
  Widget _buildTab(String text, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

        decoration: BoxDecoration(
          color: isActive ? Colors.black : Colors.grey.shade300,

          borderRadius: BorderRadius.circular(20),
        ),

        child: Text(
          text,

          style: TextStyle(color: isActive ? Colors.white : Colors.black),
        ),
      ),
    );
  }

  // 📦 API PRODUCT CARD
  Widget _buildApiProduct({
    double? rating,
    required int id,
    required String image,
    required String name,
    required String price,
    required String description,
  }) {
    final wishlistProvider = context.watch<WishlistProvider>();

    final bool isFav = wishlistProvider.isFavorite(id);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,

          MaterialPageRoute(
            builder: (_) => ProductDetailsPage(
              image: image,
              name: name,
              price: price,

              description: description,

              material: "Premium Quality",
            ),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // 🖼 IMAGE
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),

                  child: Hero(
                    tag: image,

                    child: Image.network(
                      image,

                      height: 220,
                      width: double.infinity,

                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // ❤️ FAVORITE
                Positioned(
                  top: 10,
                  right: 10,

                  child: GestureDetector(
                    onTap: () {
                      wishlistProvider.toggleFavorite(id);
                    },

                    child: CircleAvatar(
                      backgroundColor: Colors.white,

                      child: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,

                        color: isFav ? Colors.red : Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // 📝 NAME + PRICE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Expanded(
                  child: Text(
                    name,

                    maxLines: 1,

                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),

                Text(price),
              ],
            ),
            const SizedBox(height: 4),

            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),

                const SizedBox(width: 4),

                Text((rating ?? 0).toStringAsFixed(1)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      // 🔝 APPBAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        title: isSearching
            ? TextField(
                autofocus: true,

                decoration: const InputDecoration(
                  hintText: "Search products...",

                  border: InputBorder.none,
                ),

                onChanged: (value) {
                  setState(() {
                    searchQuery = value.toLowerCase();

                    final products = context.read<ProductProvider>().products;

                    searchSuggestions = products
                        .where((product) {
                          return product.title.toLowerCase().contains(
                            searchQuery,
                          );
                        })
                        .map((product) => product.title)
                        .take(5)
                        .toList();
                  });
                },
              )
            : const Text("BOUTIQUE"),

        // 🔍 SEARCH
        leading: IconButton(
          icon: Icon(isSearching ? Icons.close : Icons.search),

          onPressed: () {
            setState(() {
              isSearching = !isSearching;

              searchQuery = "";
            });
          },
        ),

        // ❤️ + 🛒
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black),

            onPressed: () {
              Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (_) => const WishlistPage(allProducts: []),
                ),
              );
            },
          ),

          Padding(
            padding: const EdgeInsets.only(right: 10),

            child: Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_bag_outlined),

                  onPressed: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(builder: (_) => const CartPage()),
                    );
                  },
                ),

                // 🔴 BADGE
                if (cartProvider.itemCount > 0)
                  Positioned(
                    right: 6,
                    top: 6,

                    child: Container(
                      padding: const EdgeInsets.all(4),

                      decoration: const BoxDecoration(
                        color: Colors.red,

                        shape: BoxShape.circle,
                      ),

                      child: Text(
                        cartProvider.itemCount.toString(),

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),

      // 📦 BODY
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // 🔘 TABS
            SizedBox(
              height: 40,

              child: ListView(
                scrollDirection: Axis.horizontal,

                children: [
                  _buildTab("All", selectedCategory == "all", () {
                    setState(() {
                      selectedCategory = "all";
                    });
                  }),

                  const SizedBox(width: 10),

                  _buildTab(
                    "Electronics",
                    selectedCategory == "electronics",
                    () {
                      setState(() {
                        selectedCategory = "electronics";
                      });
                    },
                  ),

                  const SizedBox(width: 10),

                  _buildTab("Jewelery", selectedCategory == "jewelery", () {
                    setState(() {
                      selectedCategory = "jewelery";
                    });
                  }),

                  const SizedBox(width: 10),

                  _buildTab(
                    "Men's Clothing",
                    selectedCategory == "men's clothing",

                    () {
                      setState(() {
                        selectedCategory = "men's clothing";
                      });
                    },
                  ),

                  const SizedBox(width: 10),

                  _buildTab(
                    "Women's Clothing",

                    selectedCategory == "women's clothing",

                    () {
                      setState(() {
                        selectedCategory = "women's clothing";
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            // 🔍 SEARCH SUGGESTIONS
            if (isSearching &&
                searchQuery.isNotEmpty &&
                searchSuggestions.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(bottom: 20),

                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,

                  borderRadius: BorderRadius.circular(16),
                ),

                child: ListView.builder(
                  shrinkWrap: true,

                  physics: const NeverScrollableScrollPhysics(),

                  itemCount: searchSuggestions.length,

                  itemBuilder: (context, index) {
                    final suggestion = searchSuggestions[index];

                    return ListTile(
                      leading: const Icon(Icons.search),

                      title: Text(suggestion),

                      onTap: () {
                        setState(() {
                          searchQuery = suggestion.toLowerCase();

                          searchSuggestions = [];
                        });
                      },
                    );
                  },
                ),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                const Text(
                  "Products",

                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),

                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedSort,

                      items: const [
                        DropdownMenuItem(
                          value: "default",

                          child: Text("Default"),
                        ),

                        DropdownMenuItem(
                          value: "low_high",

                          child: Text("Price ↑"),
                        ),

                        DropdownMenuItem(
                          value: "high_low",

                          child: Text("Price ↓"),
                        ),

                        DropdownMenuItem(
                          value: "rating",

                          child: Text("Top Rated"),
                        ),

                        DropdownMenuItem(
                          value: "name",

                          child: Text("Name A-Z"),
                        ),
                      ],

                      onChanged: (value) {
                        setState(() {
                          selectedSort = value!;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Consumer<ProductProvider>(
                builder: (context, productProvider, child) {
                  // Skeleton cards
                  if (productProvider.isLoading) {
                    return GridView.builder(
                      itemCount: 6,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,

                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,

                            childAspectRatio: 0.88,
                          ),

                      itemBuilder: (context, index) {
                        return Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,

                          highlightColor: Colors.grey.shade100,

                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(20),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                // IMAGE PLACEHOLDER
                                Container(
                                  height: 135,

                                  decoration: BoxDecoration(
                                    color: Colors.white,

                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),

                                const SizedBox(height: 6),

                                // TITLE
                                Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),

                                  height: 15,
                                  width: 120,

                                  color: Colors.white,
                                ),

                                const SizedBox(height: 8),

                                // PRICE
                                Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),

                                  height: 15,
                                  width: 60,

                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }

                  // ❌ ERROR
                  if (productProvider.error.isNotEmpty) {
                    return Center(child: Text(productProvider.error));
                  }

                  // 📦 PRODUCTS
                  List<ApiProduct> products = productProvider.products;
                  // 🏷 CATEGORY FILTER
                  if (selectedCategory != "all") {
                    products = products.where((product) {
                      return product.category == selectedCategory;
                    }).toList();
                  }
                  // 🔍 SEARCH
                  if (searchQuery.isNotEmpty) {
                    products = products.where((product) {
                      return product.title.toLowerCase().contains(searchQuery);
                    }).toList();
                  }
                  // 📊 SORTING
                  if (selectedSort == "low_high") {
                    products.sort((a, b) => a.price.compareTo(b.price));
                  } else if (selectedSort == "high_low") {
                    products.sort((a, b) => b.price.compareTo(a.price));
                  } else if (selectedSort == "rating") {
                    products.sort((a, b) => b.rating.compareTo(a.rating));
                  } else if (selectedSort == "name") {
                    products.sort((a, b) => a.title.compareTo(b.title));
                  }

                  return LayoutBuilder(
                    builder: (context, constraints) {
                      // 📱 RESPONSIVE COLUMNS
                      int crossAxisCount = 1;

                      if (constraints.maxWidth > 1200) {
                        crossAxisCount = 4;
                      } else if (constraints.maxWidth > 800) {
                        crossAxisCount = 3;
                      } else if (constraints.maxWidth > 600) {
                        crossAxisCount = 2;
                      }
                      return LayoutBuilder(
                        builder: (context, constraints) {
                          int crossAxisCount = 1;

                          if (constraints.maxWidth > 1200) {
                            crossAxisCount = 4;
                          } else if (constraints.maxWidth > 800) {
                            crossAxisCount = 3;
                          } else if (constraints.maxWidth > 600) {
                            crossAxisCount = 2;
                          }

                          return GridView.builder(
                            itemCount: products.length,

                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,

                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,

                                  childAspectRatio: 0.85,
                                ),

                            itemBuilder: (context, index) {
                              final product = products[index];

                              return _buildApiProduct(
                                id: product.id,

                                image: product.image,

                                name: product.title,

                                price: "\$${product.price}",

                                description: product.description,

                                rating: product.rating,
                              );
                            },
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
