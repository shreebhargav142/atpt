import 'package:atpt/view/auth/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isOn = false;
  bool isOnn=false;// current toggle value

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF942023),
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,)),
        title: Text('Accounts',style: GoogleFonts.poppins(color:Colors.white,fontSize: 20,fontWeight: FontWeight.w600),),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Image.asset('assets/images/avatar.png',width: 120,),
              ),
              Text('Shree Infotech',style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w500),),
              Text('shreeinfotech@gmail.com',style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w400,color: Color(0xFF838383)),),
              Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 18.0,top: 18,right: 18,bottom: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('My Account',style: GoogleFonts.poppins(fontWeight: FontWeight.w500,fontSize: 16,),),
                            SizedBox(height: 15,),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(children: [
                                  Icon(Icons.person),
                                  SizedBox(width: 20,),
                                  Text('Personal Information',style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500),)
                                ],),
                                SizedBox(height: 7,),
                                Row(children: [
                                  Icon(Icons.language_outlined),
                                  SizedBox(width: 20,),
                                  Text('Language',style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500),),
                                  SizedBox(width: 90,),
                                  Text('English',style: GoogleFonts.poppins(fontSize: 13,color: Colors.black38),)
                                ],),
                                SizedBox(height: 7,),
                                Row(children: [
                                  Icon(Icons.privacy_tip_outlined),
                                  SizedBox(width: 20,),
                                  Text('Privacy Policy',style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500),)
                                ],),
                                SizedBox(height: 7,),
                                Row(children: [
                                  Icon(Icons.settings),
                                  SizedBox(width: 20,),
                                  Text('Settings',style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500),)
                                ],),],
                            )
          
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 15,),
                    Card(
          
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 18.0,top: 18,right: 18,bottom: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Notifications',style: GoogleFonts.poppins(fontWeight: FontWeight.w500,fontSize: 16,),),
                            SizedBox(height: 15,),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(children: [
                                  Icon(Icons.notifications_none_outlined),
                                  SizedBox(width: 20,),
                                  Text('Push Notification',style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500),),
                                  Spacer(),
                                  Transform.scale(
                                    scale: 0.6,
                                    child: Switch(value: isOn,activeColor: Colors.green, onChanged: (value){
                                      setState(() {
                                        isOn=value;
                                      });
                                    }),
                                  )
          
                                ],),
                                Row(children: [
                                  Icon(Icons.notifications_none_outlined),
                                  SizedBox(width: 17,),
                                  Text('Promotional Notifications',style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500),),
                                  Spacer(),
                                  Transform.scale(
                                    scale: 0.6,
                                    child: Switch(value: isOnn,activeColor: Colors.green, onChanged: (value){
                                      setState(() {
                                        isOnn=value;
                                      });
                                    }),
                                  )
          
                                ],),
                                ],
                            )
          
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 15,),
                    Card(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8.0,top: 18,right: 18,bottom: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('More',style: GoogleFonts.poppins(fontWeight: FontWeight.w500,fontSize: 16,),),
                            SizedBox(height: 15,),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(children: [
                                  IconButton(onPressed: (){},icon: Icon(Icons.info_outline),),
                                  SizedBox(width: 20,),
                                  Text('Help Center',style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500),)
                                ],),
                                SizedBox(height: 7,),
                                Row(children: [
                                  IconButton(onPressed: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
                                  },icon:Icon(Icons.exit_to_app,color: Colors.black,)),
                                  SizedBox(width: 20,),
                                  Text('LogOut',style: GoogleFonts.poppins(color:Colors.red,fontSize: 14,fontWeight: FontWeight.w500),)
                                ],),
                               ],
                            )
          
                          ],
                        ),
                      ),
                    ),
          
          
                  ],
                ),
              )
          
            ],
          ),
        ),
      ),
    );
  }
}
