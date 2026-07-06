import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ui_app/sample_data/address_model.dart';
import 'package:ui_app/sample_data/order_model.dart';
import 'package:ui_app/sample_data/products.dart'; // Ensure this contains your 'products' list
import 'package:ui_app/sample_data/cart_model.dart';
import 'package:ui_app/Screens/root_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  // Register Adapters
  Hive.registerAdapter(ProductAdapter());
  Hive.registerAdapter(CartModelAdapter());
  Hive.registerAdapter(OrderModelAdapter());
  Hive.registerAdapter(AddressModelAdapter());

  // Open Boxes
  await Hive.openBox<Product>('productBox');
  await Hive.openBox<CartModel>('cartBox');
  await Hive.openBox<OrderModel>('ordersBox');
  await Hive.openBox<AddressModel>('addressBox');




  // POPULATE DATA IF EMPTY
  final box = Hive.box<Product>('productBox');
  if (box.isEmpty) {
    await box.addAll(products); // 'products' comes from your products.dart file
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RootScreen(),
    );
  }
}