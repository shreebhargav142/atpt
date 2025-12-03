import 'package:atpt/view/bottom_screens/model/address_model.dart';
import 'package:atpt/view/bottom_screens/widget/shipping_address.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  List<AddressModel> addresses = [
    AddressModel(
      type: "Home",
      icon: Icons.home_outlined,
      address: "Abc, Swastik Society, Sardar Patel, Stadium Road, Navrangpura...",
    ),
    AddressModel(
      type: "Work",
      icon: Icons.work_outline,
      address: "Abc, Swastik Society, Sardar Patel, Stadium Road, Navrangpura...",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Positioned(
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.close, color: Colors.white),
          ),
        ),
        Image.asset('assets/images/sheet.png', height: 680),
        Padding(
          padding: EdgeInsets.only(bottom: 0, left: 20, right: 20, top: 50),

          child: Padding(padding: EdgeInsets.all(18),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text(
                 "Select an address",
                 style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
               ),
               const Divider(thickness: 2,),
               const SizedBox(height: 14),
               ElevatedButton(onPressed: (){
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>ShippingAddressScreen()));
               }, style:ElevatedButton.styleFrom(
                 elevation: 0,
                 backgroundColor: Colors.white,
                 minimumSize: Size(120,50),
                 shape: RoundedRectangleBorder(

                   borderRadius: BorderRadius.circular(12),
                   side: BorderSide(color: Colors.black12)
                 )
               ),child: Row(
                 children: [
                   Icon(Icons.add,color: Colors.red,),
                   SizedBox(width: 20,),
                   Text('Add Address',style: GoogleFonts.poppins(fontSize: 15,fontWeight: FontWeight.w500,color: Colors.red),),
                   Spacer(),
                   Icon(Icons.arrow_forward_ios,color: Colors.black54,size: 20,)
                 ],
               )),
               SizedBox(height: 10,),
               Text('Saved To',style: GoogleFonts.poppins(fontWeight: FontWeight.w500,fontSize: 18,color: Colors.black87),),
               ListView.builder(
                 shrinkWrap: true,
                 physics: NeverScrollableScrollPhysics(),
                 itemCount: addresses.length,
                 padding: const EdgeInsets.all(16),
                 itemBuilder: (context, index) {
                   return AddressCard(addresses[index]);
                 },
               ),

              ],
           ),
          )
        )
        ,
      ]
      ,
    );
  }
}
Widget AddressCard(AddressModel address) {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.symmetric(horizontal: 1,vertical: 10),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 6, spreadRadius: 1),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text(
          "DELIVERY TO",
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 10),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              address.icon,
              size: 28,
              color: Colors.black87,
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    address.type ?? '',
                    style: GoogleFonts.poppins(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address.address ?? '',
                    maxLines: 3,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.6,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        Row(
          children: [
            Icon(Icons.more_horiz_outlined, color: Colors.red.shade700),
            const SizedBox(width: 20),
            Icon(Icons.share_outlined, color: Colors.red.shade700),
          ],
        ),
      ],
    ),
  );
}



