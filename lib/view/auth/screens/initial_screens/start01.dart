import 'package:atpt/view/auth/screens/initial_screens/start02.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Start01 extends StatelessWidget {
  const Start01({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // 1. Top Spacing (Responsive)
              SizedBox(height: 40.h),

              // 2. Image (Fixed responsive height)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                child: SizedBox(
                  height: 330.h, // Takes up proportional height
                  child: Image.asset(
                    'assets/images/delievery_boy.gif',
                    fit: BoxFit.contain,
                  ),
                ),
              ),


              const SizedBox(height: 60,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 45,right: 50),
                    child: Text(
                      '🍴 Curated Menus, Your Way',
                      style: GoogleFonts.poppins(
                        fontSize: 24.sp, // Scalable font
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: 15.h),

                  Padding(
                    padding: const EdgeInsets.only(left: 85,right: 50),
                    child: Text(
                      'Choose from specially designed party',
                      style: GoogleFonts.poppins(
                        fontSize: 16.sp,
                        color: Colors.black54,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 60,right: 40),
                    child: Text(
                      'packages or handpick dishes to create the',
                      style: GoogleFonts.poppins(
                        fontSize: 16.sp,
                        color: Colors.black54,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 85),
                    child: Text(
                      'perfect spread for your celebration.',
                      style: GoogleFonts.poppins(
                        fontSize: 16.sp,
                        color: Colors.black54,
                        height: 1.5,
                      ),
                    ),
                  ),


                  SizedBox(height: 40.h),

                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Start02()));
                      },
                      style: ElevatedButton.styleFrom(
                        // Fixed responsive size: 320 width, 50 height
                        fixedSize: Size(290.w, 40.h),
                        backgroundColor: const Color(0xFF942023),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r), // Radius
                        ),
                      ),
                      child: Text(
                        'Next',
                        style: GoogleFonts.poppins(
                            color: Colors.white, fontSize: 16.sp),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}