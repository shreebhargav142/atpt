import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import this
import 'package:google_fonts/google_fonts.dart';
import 'initial_screens/start01.dart';

class InitialScreen extends StatelessWidget {
  const InitialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: SizedBox(
            width: double.infinity, // Ensures full width
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // 1. Image Spacing & Size
                Padding(
                  // .w scales based on width, .h scales based on height
                  padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 50.h),
                  child: SizedBox(
                    height: 330.h, // Fixed relative height for the image
                    child: Image.asset(
                      'assets/images/hii.gif',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // 2. Text Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 58.0),
                      child: Text(
                        '🎉 Anytime is Party Time!',
                        style: GoogleFonts.poppins(
                          fontSize: 23.sp, // .sp for fonts ensures accessibility support
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h), // .h for vertical spacing

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Combined text for perfect wrapping
                        Padding(
                          padding: const EdgeInsets.only(left: 62,right: 50),
                          child: Text(
                            'From Header to get-togethers-discover',
                            style: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              color: Colors.black54,
                              height: 1.5,
                            ),
                          ),

                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 78,right: 50),
                          child: Text(
                            'ready-made party packages and ',
                            style: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              color: Colors.black54,
                              height: 1.5,
                            ),
                          ),

                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 65,right: 50),
                          child: Text(
                            'customize menu at your fingertips.',                            style: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              color: Colors.black54,
                              height: 1.5,
                            ),
                          ),

                        ),


                        SizedBox(height: 30.h),

                        // 3. Responsive Button
                        Center(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const Start01()),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              // FIX: Don't use horizontal padding for width.
                              // Use fixedSize or minimumSize with .w
                              fixedSize: Size(320.w, 40.h),
                              backgroundColor: const Color(0xFF942023),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r), // .r for radius
                              ),
                              elevation: 2,
                            ),
                            child: Text(
                              'Next',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}