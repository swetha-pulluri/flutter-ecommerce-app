import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(title: const Text("Profile"), centerTitle: true),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              // 👤 PROFILE IMAGE
              const CircleAvatar(
                radius: 50,

                backgroundImage: AssetImage("assets/profile.jpg"),
              ),

              const SizedBox(height: 16),

              // 👤 NAME
              const Text(
                "Swetha Pulluri",

                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 6),

              // 📧 EMAIL
              const Text(
                "swetha@example.com",

                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),

              const SizedBox(height: 30),

              // 📦 MENU ITEMS
              _buildTile(icon: Icons.shopping_bag_outlined, title: "My Orders"),

              _buildTile(icon: Icons.favorite_border, title: "Wishlist"),

              _buildTile(
                icon: Icons.location_on_outlined,
                title: "Shipping Address",
              ),

              _buildTile(
                icon: Icons.payment_outlined,
                title: "Payment Methods",
              ),

              _buildTile(icon: Icons.settings_outlined, title: "Settings"),

              _buildTile(icon: Icons.help_outline, title: "Help & Support"),

              const SizedBox(height: 20),
              Consumer<ThemeProvider>(
                builder: (context, themeProvider, child) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 14),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: SwitchListTile(
                      title: const Text("Dark Mode"),

                      secondary: const Icon(Icons.dark_mode),

                      value: themeProvider.isDarkMode,

                      onChanged: (value) {
                        themeProvider.toggleTheme(value);
                      },
                    ),
                  );
                },
              ),

              // 🚪 LOGOUT BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,

                  minimumSize: const Size(double.infinity, 50),
                ),

                onPressed: () {},

                child: const Text("LOG OUT"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 📦 REUSABLE TILE
  Widget _buildTile({required IconData icon, required String title}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(14),
      ),

      child: ListTile(
        leading: Icon(icon),

        title: Text(title),

        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
