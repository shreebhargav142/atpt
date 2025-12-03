import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bottom_screens/model/coupon_model.dart';
import '../bottom_screens/widget/couple_provider.dart';

class CouponScreen extends StatelessWidget {
  const CouponScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CouponViewModel>(context);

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
          padding: EdgeInsets.only(bottom: 0, left: 20, right: 20, top: 30),

          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(
                    "Active Offers",
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const Divider(thickness: 2,),
                  const SizedBox(height: 14),

                  // TextField + Apply Button
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          
                          decoration: InputDecoration(

                            hintText: "Enter Offer Code",hintStyle: GoogleFonts.poppins(fontSize: 13,fontWeight: FontWeight.w600),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: Colors.black12
                                )
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.black12
                              )
                            ),
                          ),
                          cursorColor: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 18),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)
                          )
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child:  Text("Apply",style: GoogleFonts.poppins(fontWeight: FontWeight.w600),),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Coupons Grid
                  SafeArea(
                    child: GridView.builder(
                      itemCount: provider.coupons.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisExtent: 208,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,


                          ),
                      shrinkWrap: true,
                      physics:NeverScrollableScrollPhysics() ,
                      itemBuilder: (context, index) {
                        final coupon = provider.coupons[index];
                        return couponCard(coupon);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget couponCard(CouponModel coupon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Red Badge
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.red.shade700,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                coupon.title ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            coupon.code ?? '',
            style:  GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
          ),

          Text(
            coupon.description ?? '',
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
           Divider(thickness: 2,color: Colors.black12,),
          Center(child: TextButton(onPressed: (){}, child: Text('Apply Code',style: GoogleFonts.poppins(fontSize: 12,fontWeight: FontWeight.w500,color: Colors.black38),),style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: const Size(50, 10),
          ),))
        ],
      ),
    );
  }
}
