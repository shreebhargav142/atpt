import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data based on your screenshot
    final List<Map<String, String>> notifications = [
      {
        'title': 'Order placed',
        'details': 'Snacks Combo Vegetarian-10 Person - ₹2500',
        'status': 'Your order has been placed',
      },
      {
        'title': 'Order placed',
        'details': 'Snacks Combo Vegetarian-10 Person - ₹2500',
        'status': 'Your order has been placed',
      },
      {
        'title': 'Order placed',
        'details': 'Snacks Combo Vegetarian-10 Person - ₹2500',
        'status': 'Your order has been placed',
      },
      {
        'title': 'Order placed',
        'details': 'Snacks Combo Vegetarian-10 Person - ₹2500',
        'status': 'Your order has been placed',
      },
      {
        'title': 'Order placed',
        'details': 'Snacks Combo Vegetarian-10 Person - ₹2500',
        'status': 'Your order has been placed',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          padding: EdgeInsets.zero,
          icon:  Icon(Icons.arrow_back_ios_new, fontWeight:FontWeight.w800,size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Notification",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(
          color: Color(0xFFEEEEEE),
          thickness: 1,
          height: 30,
        ),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.inventory_2_outlined, // Package/Box icon
                  color: Colors.black54,
                  size: 24,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title']!,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['details']!,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item['status']!,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}