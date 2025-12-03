import 'package:atpt/view/bottom_screens/packet_screen.dart';
import 'package:atpt/view/bottom_screens/widget/order_history.dart';
import 'package:atpt/view/bottom_screens/widget/track_order.dart';
import 'package:atpt/view/home/notification_screen.dart';
import 'package:atpt/view/home/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dots_indicator/dots_indicator.dart';

import '../bottom_screens/cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final _totalDots = 5;
  double _currentPosition = 0.0;
  double _validPosition(double position) {
    if (position >= _totalDots) return 0.0;
    if (position < 0.0) return _totalDots - 1;
    return position;
  }

  void _updatePosition(double position) {
    setState(() => _currentPosition = _validPosition(position));
  }

  Widget _buildRow(List<Widget> widgets) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: widgets,
      ),
    );
  }
  Widget _buildDot({required bool isSelected}) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? Color(0xFFFF0000) : Colors.grey.shade300,
      ),
    );
  }

  String getPrettyCurrPosition() {
    return (_currentPosition + 1).toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(left: 16.0,right: 16,top: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileScreen()));
                      },
                        child: Image.asset(
                          'assets/images/profile.png',
                          width: 30,
                          height: 30,
                        ),
                      ),
                  SizedBox(width: 20,),
                  Column(children: [
                    Text('DELIEVER TO',style: GoogleFonts.sen(fontSize: 12,fontWeight:FontWeight.w600,color:Color(0xFFF1AF1B)),),
                    Row(
                      children: [
                        Text('Shubh House',style: GoogleFonts.sen(fontSize: 12.02,color: Colors.black87),),
                        const SizedBox(width: 8,),
                        Icon(Icons.arrow_drop_down,size: 14,)
                      ],
                    )
                  ],),
                  SizedBox(width: 135,),
                  IconButton(onPressed:(){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>const NotificationScreen()));
                  },icon: Icon(Icons.notifications_none_outlined,size: 25,))
                ],
              ),
               SizedBox(height: 10,) ,
              _buildGreetingHeader(),
              const SizedBox(height: 20),
              _buildSearchBar(),
              const SizedBox(height: 20),
              _buildPromoBanner(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(isSelected: true),   // selected → blue
                  const SizedBox(width: 6),
                  _buildDot(isSelected: false),
                  const SizedBox(width: 6),
                  _buildDot(isSelected: false),
                ],
              ),

              const SizedBox(height: 25),
              _buildSectionTitle("ATPT Recommendation", "See All"),
              SizedBox(height: 10,),
              _buildProductCard(),
              _buildProCard(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildGreetingHeader() {
    return RichText(
      text: TextSpan(
        text: 'Hey Shree Infotech, ',
        style: GoogleFonts.poppins(
          color: Colors.black87,
          fontSize: 16,
        ),
        children: [
          TextSpan(
            text: 'Good Afternoon!',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Search anything you want",
          hintStyle: GoogleFonts.poppins(color: Colors.grey.shade500, fontSize: 14),
          prefixIcon: Icon(Icons.search, color: Colors.grey.shade500),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Image.asset('assets/images/add.png')
    );
  }

  Widget _buildSectionTitle(String title, String actionText) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.sen(
            fontSize: 18,
            color: const Color(0xFF333333),
            fontWeight: FontWeight.w500,
          ),
        ),
        Row(
          children: [
            GestureDetector( // No default padding
              onTap: () {},
              child: Row( // Row use kiya taaki text aur icon ek line me rahe
                children: [
                  Text(
                    actionText,
                    style: GoogleFonts.sen(fontSize: 14, color: Colors.black, fontWeight: FontWeight.w500),
                  ),
                  const Icon(Icons.chevron_right, size: 18, color: Colors.black),
                ],
              ),
            )  ,          Icon(Icons.chevron_right, size: 18, color: Colors.black),
          ],
        )
      ],
    );
  }

  Widget _buildProductCard() {
    return SizedBox(
      width:double.infinity,
      child: AspectRatio(aspectRatio:12/9,child: Image.asset('assets/images/recom_1.png',fit: BoxFit.cover,)),
    );
  }

  Widget _buildProCard(){
    return SizedBox(
        width: double.infinity,
        child: ClipRRect(borderRadius:BorderRadius.circular(12),child: AspectRatio(aspectRatio:12/9,child: Image.asset('assets/images/recom_2.png',fit: BoxFit.cover,))));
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
        break;

        case 1: // Packages
        Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PacketScreen()),
        );
        break;

        case 2: // Wishlist

        break;

        case 3: // Cart
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CartScreen()),
          );
        break;

        case 4: // Order History
         Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderHistoryScreen()));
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