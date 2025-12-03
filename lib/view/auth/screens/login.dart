import 'package:atpt/view/auth/screens/forgot_pass.dart';
import 'package:atpt/view/auth/screens/initial_screens/done_screen.dart';
import 'package:atpt/view/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Login extends StatefulWidget {

  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController= TextEditingController();
  final TextEditingController _passwordController= TextEditingController();
  bool isChecked=false;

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
        title: Text('Login', style: GoogleFonts.poppins(color: Colors.white)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 28,top: 28,right: 28,bottom: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text('Email', style: GoogleFonts.poppins(fontSize: 16)),
                SizedBox(height: 10,),
                TextField(
                  cursorColor: Colors.black,
                  controller: _emailController,
                  decoration: InputDecoration(
                      hintText: 'Enter your email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black54),
                      borderRadius: BorderRadius.circular(12)
                    )
                  ),
                ),
                SizedBox(height: 15),
                Text('Password', style: GoogleFonts.poppins(fontSize: 16)),
                SizedBox(height: 10,),
                TextField(
                  cursorColor: Colors.black,
                  controller:_passwordController,
                  decoration: InputDecoration(
                      hintText: 'Enter your password',
                    hintStyle: GoogleFonts.poppins(fontSize: 14),
                    focusColor: Colors.black,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.black)
                    ),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
          
                        borderSide: BorderSide(color: Colors.black54)
                    )
                  ),
                ),
                SizedBox(height: 10,),
                Row(
                  children: [
                        Checkbox(value: isChecked,
                        activeColor: Colors.green,
                          onChanged: (newBool){
                            setState(() {
                              isChecked=newBool!;
                            });
                            },
                        ),
                        SizedBox(width: 5,),
                        Text('Remember me', style: GoogleFonts.poppins(fontSize: 14)),
                        SizedBox(width: 15,),
                        TextButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPass()));
                        }, child: Text('Forgot password?',style: GoogleFonts.poppins(fontSize: 11),)),
                        SizedBox(height: 15,),
          
                  ],
                ),
                SizedBox(height: 10,),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>DoneScreen()));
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
                Image.asset('assets/images/pattern.png'),
          
          
              ],
            ),
          ),
        ),
      ),
    );
  }
}
