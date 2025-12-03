import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../home/home_screen.dart';


class DoneScreen extends StatefulWidget {
  const DoneScreen({super.key});

  @override
  State<DoneScreen> createState() => _DoneScreenState();
}

class _DoneScreenState extends State<DoneScreen> {
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset('assets/images/donee.gif'),
          Text(
            'Welcome to ATPT!',
            style: GoogleFonts.nunito(
              fontWeight: FontWeight.bold,
              fontSize: 28,
              color: Color(0xFF232323),
            ),
          ),
          SizedBox(height: 15,),
          Padding(
            padding: const EdgeInsets.only(left: 28.0),
            child: Text(
              'Your account has been successfully created. ',
              style: GoogleFonts.manrope(
                fontSize: 15,
                color: Color(0xFF727272),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 18.0),
            child: Text(
              'You are now ready to explore a word of ',
              style: GoogleFonts.manrope(
                fontSize: 15,
                color: Color(0xFF727272),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 25.0),
            child: Text(
              'delicious food and convenient ordering.',
              style: GoogleFonts.manrope(
                fontSize: 16,
                color: Color(0xFF727272),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
