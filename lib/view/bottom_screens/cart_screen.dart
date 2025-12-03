import 'package:atpt/view/bottom_screens/model/coupon_model.dart';
import 'package:atpt/view/bottom_screens/widget/address_screen.dart';
import 'package:atpt/view/bottom_screens/widget/couple_provider.dart';
import 'package:atpt/view/bottom_screens/widget/menu_item.dart';
import 'package:atpt/view/bottom_screens/widget/order_confirm.dart';
import 'package:atpt/view/home/coupon_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  DateTime? selectedDate;
  String? selectedTime;
  bool isChecked=false;

  List<Map<String, dynamic>> cartItems = [
    {
      "name": "Milk Shake",
      "rating": "4.8",
      "kcal": "150 Kcal",
      "image": "assets/images/rajma.jpg",
      "count": 1,
    },
    {
      "name": "Thick Shake",
      "rating": "4.8",
      "kcal": "150 Kcal",
      "image": "assets/images/rajma.jpg",
      "count": 1,

    }
  ];

  TextEditingController instructionsController = TextEditingController();
  TextEditingController couponController = TextEditingController();
  int count=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Cart",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios,color: Colors.black,))
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(left: 15,right: 15,),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             Padding(
               padding: const EdgeInsets.only(left: 8.0),
               child: Row(
                 children: [
                   Text('Delievery Date',style: GoogleFonts.poppins(fontWeight: FontWeight.w600,fontSize: 16,color: Colors.black),),
                   const SizedBox(width: 60,),
                   Text('Delievery Time',style: GoogleFonts.poppins(fontWeight: FontWeight.w600,fontSize: 16,color: Colors.black),),

                 ],
               ),
             ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  deliveryBox(
                    value: selectedDate == null
                        ? "Select a date"
                        : DateFormat("dd/MM/yyyy").format(selectedDate!),
                    onTap: pickDate,
                    icon: Icons.calendar_today
                  ),
                  deliveryBox(
                    value: selectedTime ?? "Select a time",
                    onTap: pickTime,
                    icon: Icons.access_alarm
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ITEM DETAILS TITLE
               Text(
                "Item Details",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 10),

              // ITEM CARDS ------------------------------------------------
              Column(
                children: List.generate(cartItems.length, (index) {
                  final item = cartItems[index];
                  return itemCard(item, index);
                }),
              ),

              const SizedBox(height: 15),

               Text(
                "Enter Special Instructions",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 90,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12),
                ),
                child: TextField(
                  controller: instructionsController,
                  maxLines: 4,
                  decoration:
                  const InputDecoration(border: InputBorder.none),
                ),
              ),

              const SizedBox(height: 20),

              // COUPON CODE ----------------------------------------------
              Container(
                height: 45,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12)
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Coupon Code',style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500),),
                      TextButton(
                          onPressed: (){
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: Colors.transparent,
                          isScrollControlled: true, // 👈 Important for full height sheet
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(500)),
                          ),

                          builder: (context) => SizedBox(
                              height: MediaQuery.of(context).size.height*0.85,
                              child: CouponScreen()),
                        );
                      }, child: Text('APPLY COUPON',style: GoogleFonts.poppins(fontSize: 14,color: Color(0xFF00980D),fontWeight: FontWeight.w500),)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
               Text(
                "Bill Details",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),

              Container(
                height: 184,
                width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black12)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(children:[billRow("Sub Total", "400.00"),
                              billRow("Discount", "0"),
                              billRow("Delivery Charge", "0"),
                              billRow("GST (5%)", "32.50"),
                    const Divider(thickness: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Grand Total",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "₹ 432.50",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
                  ]),
                ),),
              SizedBox(height: 20,),
              Text('Delievery Address',style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w600),),
              SizedBox(height: 10,),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black12)
                ),
                child: Row(children:[
                  IconButton(onPressed: (){}, icon: Icon(Icons.location_on,size: 22,)),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Column(
                      children: [
                        Text('Work',style: GoogleFonts.poppins(fontWeight: FontWeight.w400,fontSize: 13),),
                        Text('Please enter your address',style: GoogleFonts.poppins(fontWeight: FontWeight.w400,fontSize: 12),),
                      ],
                    ),
                  ),
                  Spacer(),
                  TextButton(onPressed: (){
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.transparent,
                      isScrollControlled: true, // 👈 Important for full height sheet
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(500)),
                      ),

                      builder: (context) => SizedBox(
                          height: MediaQuery.of(context).size.height*0.85,
                          width: MediaQuery.of(context).size.width*0.85,
                          child: AddressScreen()),
                    );
                  }, child: Text('Change',style: GoogleFonts.poppins(fontWeight: FontWeight.w500,color: Color(0xFF183D6A),fontSize: 12),)),
                ]),),



              const SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: isChecked,
                        activeColor: Colors.green,
                        onChanged: (value) {
                          setState(() {
                            isChecked = value!;
                          });
                        },
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "I accept the ",
                              style: GoogleFonts.poppins(color: Colors.black, fontSize: 14),
                            ),
                            TextSpan(
                              text: "terms & conditions",
                              style: GoogleFonts.poppins(
                                color: Colors.blue,
                                fontSize: 14,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  SafeArea(
                    child: Container(
                      height: 77,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      decoration: BoxDecoration(
                        color: Color(0xFF8A1515), // dark red background
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // PRICE + ITEM COUNT
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children:  [
                              Text(
                                "Rs. 432.50",
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "1 item Added",
                                style: GoogleFonts.poppins(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),

                          // PLACE ORDER BUTTON
                          ElevatedButton(
                            onPressed: () {
                              if (!isChecked) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Please accept terms & conditions")),
                                );
                                return;
                              }
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderConfirmationScreen()));
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              padding: EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              "Place Order",
                              style: GoogleFonts.poppins(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )

            ],
          ),
        ),
      ),
    );
  }

  // DELIVERY BOX WIDGET -----------------------------------------------
  Widget deliveryBox({
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(right: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.black12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    value,
                    style:  GoogleFonts.poppins(fontSize:14,fontWeight: FontWeight.w400,color: Color(0xFF9E9D9D)),
                  ),
                  const Spacer(),
                   Icon(icon, size: 19,color: Colors.grey,),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ITEM CARD ---------------------------------------------------------
  Widget itemCard(item, int index) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 3),
            ],
          ),
          child: Row(
            children: [
              // IMAGE
              ClipRRect(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12)),
                child: Image.asset(
                  item["image"],
                  height: 90,
                  width: 90,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item["name"],
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 14)),
                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: Color(0xFFFFB800), size: 14),
                      Text(" ${item["rating"]}",
                          style: const TextStyle(fontSize: 12)),
                      SizedBox(width: 54,),
        GestureDetector(
          onTap: () {
            if (cartItems[index]["count"] > 1) {
              setState(() {
                cartItems[index]["count"]--;
              });
            }          },
          child: CircleAvatar(
            radius: 12,
            backgroundColor: Colors.green,
            child: Icon(
              Icons.remove, size: 14, color: Colors.white,),
          ),
        ),
        SizedBox(width: 14,),
                      Text(
                        cartItems[index]["count"].toString(),
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold),
                      ),
        SizedBox(width: 14,),
        GestureDetector(
          onTap: () {
            setState(() {
              cartItems[index]["count"]++;
            });
          },
          child: CircleAvatar(
            radius: 12,
            backgroundColor: Colors.green,
            child: Icon(
              Icons.add, size: 14, color: Colors.white,),
          ),
        )],
                  ),
                  Text(item["kcal"],
                      style:
                      const TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
              Spacer(),
            ],
          ),
        ),
        Positioned(
          top: 2,
          right: 8,
          child: GestureDetector(
            onTap: () {
              setState(() {
                cartItems.removeAt(index);
              });

            },
            child:Icon(Icons.close,color: Colors.red,)
            ),
          ),


      ],
    );
  }

  // BILL ROW
  Widget billRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.black54)),
          Text("₹ $value",
              style: const TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }

  // PICK DATE
  Future pickDate() async {
    final date = await showDatePicker(

      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  // PICK TIME
  Future pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) {
      setState(() => selectedTime = time.format(context));
    }
  }
}
Widget menuCard(MenuItem item) {
  int count = 0;

  return StatefulBuilder(
    builder: (context, setState) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 4, offset: Offset(2, 2))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                item.image,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      Icon(Icons.star,
                          color: Color(0xFFFFB800), size: 14),
                      Text(
                        " ${item.rating}",
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),


                  Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Text(
                      " ${item.price}",
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  SizedBox(height: 5,),
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (count > 0) setState(() => count--);
                          },
                          child: CircleAvatar(
                            radius: 12,
                            backgroundColor: Colors.green,
                            child: Icon(
                              Icons.remove, size: 14, color: Colors.white,),
                          ),
                        ),
                        SizedBox(width: 14,),
                        Text(count.toString(), style: TextStyle(fontSize: 14,
                            fontWeight: FontWeight.bold),),
                        SizedBox(width: 14,),
                        GestureDetector(
                          onTap: () {
                            setState(() => count++);
                          },
                          child: CircleAvatar(
                            radius: 12,
                            backgroundColor: Colors.green,
                            child: Icon(
                              Icons.add, size: 14, color: Colors.white,),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}
