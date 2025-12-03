import 'dart:ui';

import 'package:atpt/view/bottom_screens/widget/router_painter.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TrackOrderScreen extends StatelessWidget {
  const TrackOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // Allows content to go behind AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text(
          "Order #TX8778",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
      body: Stack(
        children: [
          // 1. Static Map Image Background
          Positioned.fill(
            child: Image.asset(
              'assets/images/map.png',
              // Placeholder map image - Replace with your asset later
              // 'https://api.mapbox.com/styles/v1/mapbox/light-v10/static/pin-s-l+000(-122.4194,37.7749)/-122.4194,37.7749,13,0/600x800?access_token=YOUR_TOKEN',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Fallback if no internet or image fails
                return Container(
                  color: const Color(0xFFE5E5E5),
                  child: const Center(
                    child: Text("Map Background Image"),
                  ),
                );
              },
            ),
          ),

          Positioned.fill(
            child: CustomPaint(
              painter: RoutePainter(),
            ),
          ),

          // 3. Markers (Widgets for icons)
          // Source Marker
          const Positioned(
            top: 200,
            left: 50,
            child: Icon(Icons.my_location, color: Colors.red, size: 30),
          ),
          // Destination Marker (Car/Truck)
          const Positioned(
            top: 350,
            right: 80,
            child: CircleAvatar(
              backgroundColor: Colors.red,
              radius: 15,
              child: Icon(Icons.local_shipping, color: Colors.white, size: 18),
            ),
          ),


          // 4. Bottom Details Card
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.only(bottom: 20, left: 0, right: 0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // --- Gradient Header ---
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF942023), Color(0xFFF1AF1B)], // Dark Red to Orange
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: Row(
                      children: [
                         CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.white24,
                          child: Image.asset('assets/images/hoii.png'),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Pkart Logistics",
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Colors.amber, size: 14),
                                  const Icon(Icons.star, color: Colors.amber, size: 14),
                                  const Icon(Icons.star, color: Colors.amber, size: 14),
                                  const Icon(Icons.star, color: Colors.amber, size: 14),
                                  const Icon(Icons.star, color: Colors.amber, size: 14),
                                  const SizedBox(width: 5),
                                  Text(
                                    "(4.8)",
                                    style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                        // Action Buttons
                        _buildActionButton(Icons.chat),
                        const SizedBox(width: 8),
                        _buildActionButton(Icons.phone_outlined),
                      ],
                    ),
                  ),

                  // --- Body Content ---
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Estimated Delivery
                        Row(
                          children: [
                            const Icon(Icons.access_time, color: Colors.brown, size: 20),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Estimated Delivery Date",
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                Text(
                                  "12 November 2025",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Timeline (Source -> Destination)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Timeline visual
                            Column(
                              children: [
                                const Icon(Icons.radio_button_checked, color: Colors.red, size: 16),
                                Container(
                                  height: 30,
                                  width: 2,
                                  color: Colors.red.withOpacity(0.3),
                                ),
                                const Icon(Icons.navigation, color: Colors.red, size: 16),
                              ],
                            ),
                            const SizedBox(width: 12),
                            // Text Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Shubh House",
                                    style: GoogleFonts.poppins(
                                      color: Colors.grey[600],
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 26), // Match height of line
                                  Text(
                                    "Income Tax",
                                    style: GoogleFonts.poppins(
                                      color: Colors.grey[600],
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),
                        const Divider(),
                        const SizedBox(height: 10),

                        // Footer (Price)
                        Row(
                          children: [
                            const Icon(Icons.star_outline, color: Colors.brown, size: 22),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Shree Infotech",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    "INR 1,000",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }
}

