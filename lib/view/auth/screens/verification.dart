import 'package:atpt/view/auth/screens/initial_screens/done_screen.dart';
import 'package:atpt/view/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class Verification extends StatefulWidget {
  const Verification({super.key});

  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  Timer? _timer;

  String _otpCode = "";
  int _start = 57;

  String get timerText{
    final minutes=(_start ~/60).toString().padLeft(2,'0');
    final seconds=(_start % 60).toString().padLeft(2,'0');
    return '$minutes:$seconds';

  }

  void startTimer(){
    const oneSec=const Duration(seconds: 1);
    _timer = new Timer.periodic(
      oneSec,
          (Timer timer) {
        if (_start == 0) {
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );

  }
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
@override
  void initState() {
    startTimer();
    // TODO: implement initState
    super.initState();
  }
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
        title: Text(
          'Verify OTP',
          style: GoogleFonts.poppins(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 98),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Enter your OTP which has been sent to your email and completely verify your account',
                      style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
                    ),
                    SizedBox(height: 20,),
                    OtpTextField(
                      numberOfFields: 6,
                      borderWidth: 2,
                      keyboardType: TextInputType.numberWithOptions(),
                      showFieldAsBox: false,
                      borderColor: Colors.black54,
                      focusedBorderColor: Colors.black,
                      cursorColor: Colors.black,
                      enabledBorderColor: Colors.black38,
                      textStyle: GoogleFonts.poppins(fontSize: 12),
                      onCodeChanged: (code) {
                        // handle validation or something if needed
                      },
                      onSubmit: (code) {
                        setState(() {
                          _otpCode = code;
                        });
                        // TODO: verify OTP here
                        debugPrint("OTP Entered: $code");
                      },
                    ),

                   SizedBox(height: 15,),
                    Padding(
                      padding: const EdgeInsets.only(left: 18.0),
                      child: Row(
                        children: [
                          Text('Resend in',style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w500,),),
                          SizedBox(width: 12,),
                          Text(timerText,style: GoogleFonts.poppins(fontSize: 15,fontWeight: FontWeight.w500),),
                          SizedBox(width: 24,),
                          TextButton(onPressed:  _start == 0
                              ? () {
                            // when user taps Resend after timer is finished
                            setState(() {
                              _start = 57; // reset seconds (or 60, 120, etc.)
                            });
                            startTimer();

                            // TODO: call your resend OTP API here
                            debugPrint("Resend OTP tapped");
                          }
                              : null, child: Text('Resend',style: GoogleFonts.poppins(fontSize: 16,color: Colors.blue,fontWeight: FontWeight.w600),))
                        ],
                      ),
                    ),
                    SizedBox(height: 35),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>DoneScreen()));
                      },
                      child: Text('Confirm',style: GoogleFonts.poppins(fontSize:14,color: Colors.white,),),
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(380, 40),
                        backgroundColor: Color(0xFF942023),
                        shape:
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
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
