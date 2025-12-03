import 'package:atpt/view/bottom_screens/widget/order_confirm.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShippingAddressScreen extends StatefulWidget {
  const ShippingAddressScreen({super.key});

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  // State Variables for Selections
  String selectedSaveAs = "Work"; // Default selected
  String? selectedCountry; // Null by default
  String? selectedState;   // Null by default
  String? selectedCity;    // Null by default
  bool isShippingChecked = true;

  // Static Data Lists
  final List<String> countries = ["INDIA", "USA", "UK", "CANADA"];
  final List<String> states = ["Gujarat", "Maharashtra", "Delhi", "Karnataka"];
  final List<String> cities = ["Ahmedabad", "Surat", "Vadodara", "Rajkot"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: Text(
          "Shipping Address",
          style: GoogleFonts.poppins(
              color: Colors.black, fontSize: 19, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. SAVE AS SECTION
              _buildLabel("Save As"),
              const SizedBox(height: 10),
              Row(
                children: [
                  _buildTypeButton("Home", Icons.home_outlined),
                  const SizedBox(width: 10),
                  _buildTypeButton("Work", Icons.work_outline),
                  const SizedBox(width: 10),
                  _buildTypeButton("Other", Icons.location_on_outlined),
                ],
              ),
        
              const SizedBox(height: 20),
        
              // 2. COUNTRY DROPDOWN
              _buildLabel("Country"),
              const SizedBox(height: 8),
              _buildDropdown(
                value: selectedCountry,
                items: countries,
                hintText: "Select Country", // Hint Text Added
                onChanged: (val) => setState(() => selectedCountry = val),
              ),
        
              const SizedBox(height: 20),
        
              // 3. STATE & CITY ROW
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("State"),
                        const SizedBox(height: 8),
                        _buildDropdown(
                          value: selectedState,
                          items: states,
                          hintText: "Select State", // Hint Text Added
                          onChanged: (val) => setState(() => selectedState = val),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15), // Gap between State and City
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("City"),
                        const SizedBox(height: 8),
                        _buildDropdown(
                          value: selectedCity,
                          items: cities,
                          hintText: "Select City", // Hint Text Added
                          onChanged: (val) => setState(() => selectedCity = val),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
        
              const SizedBox(height: 20),
        
              // 4. ADDRESS TEXTFIELDS
              _buildLabel("Address 1"),
              const SizedBox(height: 8),
              TextFormField(
                cursorColor: Colors.black,
                decoration: _inputDecoration(
                  hintText: "Enter Address",
                  suffixIcon: const Icon(Icons.location_on, size: 25, color: Colors.blue),
                ),
              ),
        
              const SizedBox(height: 20),
        
              _buildLabel("Address 2"),
              const SizedBox(height: 8),
              TextFormField(
                cursorColor: Colors.black,
                decoration: _inputDecoration(hintText: "Please Enter Address"),
              ),
        
              const SizedBox(height: 20),
        
              _buildLabel("Delivery Instructions"),
              const SizedBox(height: 8),
              TextFormField(
                cursorColor: Colors.black,
                maxLines: 3,
                decoration: _inputDecoration(hintText: ""),
              ),
        
              const SizedBox(height: 20),
        
              // 5. CHECKBOX ROW
              Row(
                children: [
                  SizedBox(
                    height: 24,
                    width: 24,
                    child: Checkbox(
                      value: isShippingChecked,
                      activeColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      side: const BorderSide(color: Colors.grey, width: 1.5),
                      onChanged: (val) {
                        setState(() {
                          isShippingChecked = val!;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "Save shipping address",
                    style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
                  )
                ],
              ),
        
              const SizedBox(height: 30),
        
              // 6. SAVE BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderConfirmationScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B1D24),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Save Address",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 14, 
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
    );
  }

  // Logic for Home/Work/Other Buttons
  Widget _buildTypeButton(String title, IconData icon) {
    bool isSelected = selectedSaveAs == title;
    return Expanded(
      child: ElevatedButton.icon(
        onPressed: () {
          setState(() {
            selectedSaveAs = title;
          });
        },
        icon: Icon(
          icon,
          size: 16,
          color: isSelected ? Colors.white : Colors.black54,
        ),
        label: Text(
          title,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            fontSize: 13,
            color: isSelected ? Colors.white : Colors.black54,
          ),
        ),
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: isSelected ? const Color(0xFF8B1D24) : Colors.grey.shade100,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  // --- UPDATED HELPER WIDGET ---
  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
    required String hintText, // New Parameter
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      // Hint text styling added here
      hint: Text(
        hintText,
        style: GoogleFonts.poppins(color: Colors.black38, fontSize: 14),
      ),
      icon: const Icon(Icons.keyboard_arrow_down),
      decoration: _inputDecoration(),
      items: items.map((String item) {
        return DropdownMenuItem(
          value: item,
          child: Text(item, style: GoogleFonts.poppins(fontSize: 14)),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  // Common Input Decoration
  InputDecoration _inputDecoration({String? hintText, Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.black38, fontSize: 14),
      suffixIcon: suffixIcon,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      filled: true,
      fillColor: Colors.grey.shade50,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      // Focused Border ko RED kiya hai (Brand Color)
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide:  BorderSide(color: Colors.grey.shade300),
      ),
    );
  }
}