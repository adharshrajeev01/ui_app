import 'package:flutter/material.dart';
import 'address_screen.dart';
// 1. Add this import to connect your order history screen
import 'package:ui_app/Screens/order_history_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView( // 2. Wrapped in SingleChildScrollView to prevent overflow
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 40, top: 20),
                child: Text(
                  "Profile",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage("assets/images/myphoto.jpeg"),
                    ),
                    const SizedBox(width: 25),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Adharsh", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                        SizedBox(height: 5),
                        Text("(9778745485)", style: TextStyle(fontSize: 15, color: Colors.grey)),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 30),
              menuTitle("Order History"),

              // 3. Updated My Orders with navigation
              menuItem(
                Icons.inventory_2_outlined,
                "My Orders",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const OrderHistoryScreen()),
                  );
                },
              ),
              const SizedBox(height: 25),
              menuTitle("My Account"),
              menuItem(Icons.person_outline, "Edit Profile"),
              menuItem(
                Icons.location_on_outlined,
                "My Address",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AddressScreen()),
                  );
                },
              ),
              const SizedBox(height: 10),
              menuTitle("Help"),
              menuItem(Icons.info_outline, "About"),
            ],
          ),
        ),
      ),
    );
  }

  Widget menuTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 35, bottom: 20),
      child: Text(text, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
    );
  }

  Widget menuItem(IconData icon, String text, {VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 35),
        leading: Icon(icon, size: 30),
        title: Text(text, style: const TextStyle(fontSize: 20)),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}