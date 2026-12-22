
import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  static const Color primaryColor = Color(0xFFFF6B35);

  Widget _buildFeature(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: primaryColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                Icons.restaurant_menu,
                color: primaryColor,
                size: 50,
              ),
            ),
          ),

          const SizedBox(height: 15),

          const Center(
            child: Text(
              'Food Ordering App',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Your favourite food, just a few taps away!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Who We Are',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Food Ordering App is designed to make food ordering simple and convenient. Browse food products, explore categories, add items to your cart, and place orders from one easy-to-use application.',
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Colors.grey,
            ),
            textAlign: TextAlign.justify,
          ),

          const SizedBox(height: 25),

          const Text(
            'Our Features',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          _buildFeature(
            Icons.restaurant,
            'Explore Food',
            'Browse different food products and categories.',
          ),

          _buildFeature(
            Icons.shopping_cart,
            'Easy Ordering',
            'Add your favourite items to cart and place orders easily.',
          ),

          _buildFeature(
            Icons.favorite,
            'Favourite Items',
            'Save your favourite food products for quick access.',
          ),

          _buildFeature(
            Icons.receipt_long,
            'Order Management',
            'View your orders and check their current status.',
          ),

          _buildFeature(
            Icons.person,
            'User Profile',
            'Manage your account information and profile.',
          ),

          const SizedBox(height: 15),

          const Divider(),

          const SizedBox(height: 10),

          const Center(
            child: Text(
              'App Information',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 12),

          const ListTile(
            dense: true,
            title: Text('Application'),
            trailing: Text('Food Ordering App'),
          ),

          const ListTile(
            dense: true,
            title: Text('Version'),
            trailing: Text('1.0.0'),
          ),

          const SizedBox(height: 15),

          const Center(
            child: Text(
              'Made with ❤️ for food lovers.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
