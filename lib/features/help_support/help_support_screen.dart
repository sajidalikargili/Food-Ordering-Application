import 'package:flutter/material.dart';
class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  static const Color primaryColor = Color(0xFFFF6B35);

  Widget _buildFAQ(String question, String answer) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        leading: const Icon(
          Icons.help_outline,
          color: primaryColor,
        ),
        title: Text(
          question,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          Text(
            answer,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.grey,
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
        title: const Text('Help & Support'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'How can we help you?',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Find answers to common questions about our food ordering app.',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 22),

          const Text(
            'Frequently Asked Questions',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          _buildFAQ(
            'How can I place an order?',
            'Browse the available food items, select your favourite products, add them to your cart, and proceed to checkout to place your order.',
          ),

          _buildFAQ(
            'How can I track my order?',
            'Open the My Orders section to check your order details and current order status, such as confirmed, preparing, out for delivery, or delivered.',
          ),

          _buildFAQ(
            'Which payment method is available?',
            'Currently, Cash on Delivery is available. You can pay when your order arrives.',
          ),

          _buildFAQ(
            'Can I cancel my order?',
            'If you need to cancel an order, contact the support team as soon as possible. Cancellation depends on the current order status.',
          ),

          _buildFAQ(
            'How can I add food to favourites?',
            'Tap the heart icon on any food item to add it to your favourites. You can view your saved items in the Favourites section.',
          ),

          _buildFAQ(
            'How can I update my profile?',
            'Visit the Profile section to view and update your available account information.',
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.support_agent,
                  size: 35,
                  color: primaryColor,
                ),
                SizedBox(height: 10),
                Text(
                  'Still need help?',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Please contact our support team for assistance with your orders or account.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
