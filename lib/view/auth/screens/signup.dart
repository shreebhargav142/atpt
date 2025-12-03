import 'package:atpt/view/auth/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';



class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController _emailController=TextEditingController();
  final TextEditingController _passwordController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF942023),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        title: Text('Sign Up', style: GoogleFonts.poppins(color: Colors.white)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Email', style: GoogleFonts.poppins(fontSize: 16)),
                    SizedBox(height: 10,),
                    TextField(
                      controller: _emailController,
                      cursorColor: Colors.black,
                      decoration: InputDecoration(
                        hintText: 'Enter your email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),

                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.black54)
                        )
                      ),
                    ),
                    SizedBox(height: 15),
                    Text('Password', style: GoogleFonts.poppins(fontSize: 16)),
                    SizedBox(height: 10,),
                    TextField(
                      cursorColor: Colors.black,
                      controller: _passwordController,
                      decoration: InputDecoration(
                        hintText: 'Enter your password',
                        hintStyle: GoogleFonts.poppins(fontSize: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.black54)
                        )
                      ),
                    ),
                    SizedBox(height: 10,),
                    Text('Confirm Password', style: GoogleFonts.poppins(fontSize: 16)),
                    SizedBox(height: 10,),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Enter your Confirm password',
                        hintStyle: GoogleFonts.poppins(fontSize: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black54),
                          borderRadius: BorderRadius.circular(12)
                        )
                      ),
                    ),
                    SizedBox(height: 25,),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
                      },
                      child: Text('Login',style: GoogleFonts.poppins(fontSize:14,color: Colors.white,),),
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(380, 40),
                        backgroundColor: Color(0xFF942023),
                        shape:
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),

                        ),
                      ),

                    SizedBox(height: 15,),
                    Image.asset('assets/images/pattern.png')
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
