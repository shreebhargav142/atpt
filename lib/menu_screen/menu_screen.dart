import 'package:atpt/view/bottom_screens/cart_screen.dart';
import 'package:atpt/view/bottom_screens/widget/order_history.dart';
import 'package:atpt/view/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../view/bottom_screens/packet_screen.dart';
import '../view/bottom_screens/widget/menu_item.dart';
import '../view/bottom_screens/widget/product_card.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _selectedIndex = 0;
  String selectedCategory = "All";


  // Categories Data
  final List<Map<String, dynamic>> menuCategories = [
    {'name': "All", 'icon': Icons.grid_view},
    {'name': "Main", 'icon': Icons.restaurant},
    {'name': "Breakfast", 'icon': Icons.free_breakfast},
    {'name': "Shakes", 'icon': Icons.local_drink},
    {'name': "Drinks", 'icon': Icons.water_drop},
    {'name': "Desserts", 'icon': Icons.cake},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon:  Icon(Icons.arrow_back_ios_new, fontWeight:FontWeight.w800,size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Menu Planning",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Horizontal Category List
          Container(
            height: 100,
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: menuCategories.length,
              itemBuilder: (context, index) {
                final category = menuCategories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: categoryButton(
                    category['name'],
                    category['icon'],
                    selectedCategory == category['name'],
                        () {
                      setState(() {
                        selectedCategory = category['name'];
                      });
                    },
                  ),
                );
              },
            ),
          ),

          // 3. GridView displaying MenuItem objects
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.70,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: sampleItems.length,
              itemBuilder: (context, index) {
                return ProductCard(item: sampleItems[index]);
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex=index;
          });

          switch (index) {
            case 0: // Home
            Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
              break;

            case 1: // Packages
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PacketScreen()),
              );
              break;

            case 2:

              break;

            case 3:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
              break;

            case 4: // Order History
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OrderHistoryScreen()),
              );
              break;
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory_2_outlined), label: 'Packages'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }

  Widget categoryButton(String title, IconData icon, bool selected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: selected ? const Color(0xFFFFB800) : Colors.white,
            child: Icon(
              icon,
              color: selected ? Colors.white : const Color(0xFFFFB800),
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? const Color(0xFF942023) : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

