import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ui_app/sample_data/products.dart';
import 'package:ui_app/Screens/product_detail_screen.dart';

class WishListScreen extends StatelessWidget {
  const WishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Wishlist")),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<Product>('productBox').listenable(),
        builder: (context, Box<Product> box, _) {
          // Filter to show only favorited items
          final wishList = box.values.where((p) => p.isFavorite).toList();

          if (wishList.isEmpty) {
            return const Center(child: Text("Your wishlist is empty."));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: wishList.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              mainAxisExtent: 250,
            ),
            itemBuilder: (context, index) {
              final product = wishList[index];
              return InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(product: product))),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEEEEE), // Light grey matching your image
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(product.image, height: 120, width: double.infinity, fit: BoxFit.cover),
                          ),
                          Positioned(
                            top: 0, right: 0,
                            child: IconButton(
                              onPressed: () {
                                product.isFavorite = false;
                                product.save(); // Automatically updates the screen
                              },
                              icon: const Icon(Icons.favorite, color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const Spacer(),
                      Text("₹${product.price}", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurpleAccent)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}