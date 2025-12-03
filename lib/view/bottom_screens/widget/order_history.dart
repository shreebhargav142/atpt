
import 'package:atpt/view/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../cart_screen.dart';
import '../model/order_item.dart';
import '../model/order_model.dart';
import '../packet_screen.dart';
import 'order_card.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  int _selectedIndex=4;
  String _selectedFilter='Pending';
  final List<OrderModel> allOrders = [
    // Order 1: Pending
    OrderModel(
      id: "Order -137",
      address: "07, Subh House,\nAhmedabad, Gujarat",
      deliveryDate: "04/10/2025, 15:00",
      status: "Pending",
      paymentStatus: "Payment successfully",
      totalAmount: 800.00,
      items: [
        OrderItem(
          image: "assets/images/gold_package.jpg",
          name: "Mixed Veg. Paneer",
          serving: "10 Person",
          quantity: 1,
          price: 400.00,
        ),
        OrderItem(
          image: "assets/images/gold_package.jpg",
          name: "Mixed Veg Paneer",
          serving: "10 Person",
          quantity: 1,
          price: 400.00,
        ),
      ],
    ),
    // Order 2: Delivered (For "All" filter demonstration)
    OrderModel(
      id: "Order -136",
      address: "B-202, Silicon Valley,\nSurat, Gujarat",
      deliveryDate: "02/10/2025, 12:00",
      status: "Delivered",
      paymentStatus: "Payment successfully",
      totalAmount: 450.00,
      items: [
        OrderItem(
          image: "assets/images/gold_package.jpg",
          name: "Paneer Butter Masala",
          serving: "10 Person",
          quantity: 1,
          price: 450.00,
        ),
      ],
    ),
  ];
  @override
  Widget build(BuildContext context) {
    List<OrderModel> displayedOrders;
    if (_selectedFilter == 'All') {
      displayedOrders = allOrders;
    } else {
      displayedOrders = allOrders.where((order) => order.status == 'Pending').toList();
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: Text(
          'Order History',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildFilterButton("Pending"),
              const SizedBox(width: 16),
              _buildFilterButton("All"),
            ],
          ),
          const SizedBox(height: 20),

          // --- Order List ---
          Expanded(
            child: displayedOrders.isEmpty
                ? Center(child: Text("No orders found", style: GoogleFonts.poppins()))
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: displayedOrders.length,
              itemBuilder: (context, index) {
                return OrderCard(order: displayedOrders[index]);
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: _buildBottomNavBar(),
    );
  }
  Widget _buildFilterButton(String text) {
    bool isSelected = _selectedFilter == text;
    return SizedBox(
      width: 100, // Fixed width for uniformity
      height: 35,
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            _selectedFilter = text;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? const Color(0xFFA52A2A) : Colors.white, // Brownish Red if selected
          foregroundColor: isSelected ? Colors.white : Colors.black,
          elevation: isSelected ? 2 : 0,
          side: isSelected ? null : const BorderSide(color: Colors.transparent), // No border for unselected
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w600,
          ),
        ),
      ),
    );
  }
  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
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

          case 2: // Cart

            break;

          case 3: // Wishlist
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
      backgroundColor: Colors.white,
      selectedItemColor: Colors.orange,
      unselectedItemColor: Colors.grey,
      elevation: 10,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.inventory_2_outlined), label: 'Packages'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Wishlist'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
      ],
    );
  }
}
