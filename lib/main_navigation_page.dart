import 'package:flutter/material.dart';

import 'home_page.dart';
import 'wishlist_page.dart';
import 'cart_page.dart';
import 'product_model.dart';
import 'profile_page.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int currentIndex = 0;

  // 📦 PRODUCTS
  final List<Product> allProducts = [
    Product(
      id: 0,
      image: "assets/coat.jpg",
      name: "Sculptural Overcoat",
      price: "\$890",
      subtitle: "Italian Wool",
      category: "all",
    ),

    Product(
      id: 1,
      image: "assets/bag.jpg",
      name: "Avenue Tote",
      price: "\$1250",
      subtitle: "Leather",
      category: "all",
    ),

    Product(
      id: 2,
      image: "assets/shirtsilk.jpg",
      name: "Silk Shirt",
      price: "\$340",
      subtitle: "Silk",
      category: "spring",
    ),

    Product(
      id: 3,
      image: "assets/watch.jpg",
      name: "Watch",
      price: "\$1100",
      subtitle: "Steel",
      category: "all",
    ),

    Product(
      id: 4,
      image: "assets/lamp.jpg",
      name: "Lamp",
      price: "\$1250",
      subtitle: "Decor",
      category: "spring",
    ),

    Product(
      id: 5,
      image: "assets/vase.jpg",
      name: "Vase",
      price: "\$340",
      subtitle: "Ceramic",
      category: "spring",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomePage(),

      WishlistPage(allProducts: allProducts),

      const CartPage(),

      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Wishlist",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
