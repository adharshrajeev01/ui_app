import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Arial",
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const AddressScreen(),
    );
  }
}

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  Widget inputField(String hint, {String? label, String? value}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                label,
                style: const TextStyle(
                    fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ),
          TextFormField(
            initialValue: value,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            // top bar
            Container(
              height: 90,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xffb8f4ee),
                    Color(0xffd8fffa),
                  ],
                ),
                border: Border(
                  bottom: BorderSide(color: Colors.grey),
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 18),
                  const Text(
                    "‹ App Store",
                    style: TextStyle(fontSize: 16),
                  ),
                  const Spacer(),

                  const Text(
                    "Your Addresses",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  const Text(
                    "CANCEL",
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(width: 20),
                ],
              ),
            ),


            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Add a new address",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),


                    // country dropdown
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      height: 90,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Text(
                            "United Kingdom",
                            style: TextStyle(fontSize: 22),
                          ),
                          Spacer(),
                          Icon(Icons.keyboard_arrow_down, size: 35)
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),


                    inputField(
                      "",
                      label: "Full Name",
                      value: "Sarah Jonas",
                    ),

                    inputField(
                      "",
                      label: "Phone number",
                      value: "+447523142467",
                    ),

                    inputField(
                      "Enter your area postcode",
                      label: "Postcode",
                    ),

                    inputField(
                      "Start typing your address to get suggestions",
                      label: "Address Line 1 (or Company Name)",
                    ),

                    inputField(
                      "",
                      label: "Address Line 2",
                    ),

                    inputField(
                      "",
                      label: "Town/City",
                    ),

                    inputField(
                      "",
                      label: "County (if applicable)",
                    ),

                    inputField(
                      "",
                      label: "Country",
                    ),

                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}