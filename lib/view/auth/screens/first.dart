import 'package:atpt/view/auth/screens/login.dart';
import 'package:atpt/view/auth/screens/signup.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class First extends StatelessWidget {
  const First({super.key});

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
                child: Image.asset('assets/images/atpt_logo.png'),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 18.0),
                child: Column(
          
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> Login()));
                      },
                      child: Text('Log in', style: TextStyle(color: Colors.white)),
                      style: ButtonStyle(
                        padding: MaterialStateProperty.all(EdgeInsets.symmetric(horizontal: 140,vertical: 10)),
                        backgroundColor: MaterialStateProperty.all(Color(0xFF942023)),
                        shape: MaterialStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 15,),
                    ElevatedButton(
                      onPressed: () {
                       Navigator.push(context, MaterialPageRoute(builder: (context)=> Signup()));
                      },
                      child: Text('Sign up', style: GoogleFonts.poppins(fontWeight:FontWeight.w600,color: Colors.yellow)),
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        side:
                          BorderSide(
                          color: Colors.yellow,
                        ),
                        minimumSize: Size(320, 40),
                        backgroundColor: Colors.white,
                        shape:
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
          
                        ),
                      ),
                    ),
                    SizedBox(height:5,),
                    Image.asset('assets/images/pattern.png'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
