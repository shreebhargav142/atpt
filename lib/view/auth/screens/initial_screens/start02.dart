import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../first.dart';


class Start02 extends StatelessWidget {
  const Start02({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 90),
                child: Image.asset('assets/images/food_delievery.gif'),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 58.0),
                    child: Text(
                      '🚀 Hassle-Free Ordering',
                      style: GoogleFonts.poppins(
                        fontSize: 21.2,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 58.0,bottom: 270),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0,right: 52),
                          child: Text(
                            'place your order in just a few taps and let us deliever deliciousness straight  to your party ',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Color(0xFF838383),
                            ),
                          ),
                        ),
                        SizedBox(height: 5,),
                        Padding(
                          padding: const EdgeInsets.
                            only(left: 59.0),
                          child: Text(
                            '- fresh,fast & fun.',
                            style: GoogleFonts.poppins(
                              color: Color(0xFF838383),
                              fontSize: 14,
                            ),
                          ),
                        ),
                        SizedBox(height: 25,),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> First()));
                          },
                          child: Text('Get Started',style: GoogleFonts.poppins(color: Colors.white),),
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(270, 40),
                            backgroundColor:Color(0xFF942023),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )],
          ),
        ),
      ),

    );
  }
}
