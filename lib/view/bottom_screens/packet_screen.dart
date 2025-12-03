import 'package:atpt/menu_screen/menu_screen.dart';
import 'package:atpt/view/bottom_screens/widget/order_history.dart';
import 'package:atpt/view/bottom_screens/widget/packet_card.dart';
import 'package:atpt/view/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'cart_screen.dart';
import 'model/packet_model.dart';


class PacketScreen extends StatefulWidget {
  const PacketScreen({super.key});

  @override
  State<PacketScreen> createState() => _PacketScreenState();
}

class _PacketScreenState extends State<PacketScreen> {
  int _selectedIndex=1;
  @override
  Widget build(BuildContext context) {
    final packages = [
      PackageModel(
        name: 'Regular Veg Package',
        subtitle: 'Vegetarian • Indian • Pure Veg',
        priceText: 'Rs. 750/- Minimum 10 pax',
        imagePath: 'assets/images/rajma.jpg',
        discountText: '50% OFF',
      ),
      PackageModel(
        name: 'Regular Non Veg Package',
        subtitle: 'Non Veg • Indian • Multi Cuisine',
        priceText: 'Rs. 810/- Minimum 10 pax',
        imagePath:'assets/images/nonnveg.jpg'),
      PackageModel(
        name: 'Silver Veg Package',
        subtitle: 'Vegetarian • North Indian',
        priceText: 'Rs. 929/- Minimum 10 pax',
        imagePath:'assets/images/silverveg.jpg'),
      PackageModel(
        name: 'Gold Package Veg',
        subtitle: 'Vegetarian • Indian • Pure Veg',
        priceText: 'Rs. 1499/- Minimum 10 pax',
        imagePath: 'assets/images/gold_package.jpg',discountText: '50% OFF',
      ),
    ];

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
          'Select Packages',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 28),
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: packages.length,
          itemBuilder: (context, index) {
            final item = packages[index];
            return PackageCard(
              package: item,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const MenuScreen())
                );
              },
            );
          },
        ),

      ),

      bottomNavigationBar: _buildBottomNavBar(),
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
          MaterialPageRoute(builder: (_) =>  OrderHistoryScreen()),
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