import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ui_app/sample_data/products.dart';
import 'package:ui_app/sample_data/cart_model.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;

  void _handleAddToCart() {
    final box = Hive.box<CartModel>('cartBox');

    // Check if the product already exists in the cart by its ID
    final existingIndex = box.values.toList().indexWhere((item) => item.product.id == widget.product.id);

    if (existingIndex != -1) {
      // If it exists, update the quantity of the existing object
      final existingItem = box.getAt(existingIndex)!;
      existingItem.quantity += quantity;
      existingItem.save();
    } else {
      // If it doesn't exist, add it as a new entry
      box.add(CartModel(product: widget.product, quantity: quantity));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Added to cart!"), duration: Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(widget.product.image, width: double.infinity, height: 300, fit: BoxFit.contain),
            const SizedBox(height: 20),

            // Product Name and Rating
            Text(widget.product.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                Text(" ${widget.product.rating} (${widget.product.stock} reviews)"),
              ],
            ),
            const SizedBox(height: 20),

            // Price - Add to Cart - Quantity Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("₹${widget.product.price}",
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.deepPurpleAccent)),

                // Centered Add to Cart Button
                ElevatedButton(
                  onPressed: _handleAddToCart,
                  child: const Text("Add to Cart"),
                ),

                // Right-aligned Quantity Controls
                Row(
                  children: [
                    IconButton(
                        icon: const Icon(Icons.remove_circle, color: Colors.deepPurpleAccent),
                        onPressed: () => setState(() { if(quantity > 1) quantity--; })),
                    Text("$quantity", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    IconButton(
                        icon: const Icon(Icons.add_circle, color: Colors.deepPurpleAccent),
                        onPressed: () => setState(() => quantity++)),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Text("About", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(widget.product.description),
            const SizedBox(height: 10),
            const Text("Key Features", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.black, padding: const EdgeInsets.symmetric(vertical: 15)),
          onPressed: () { /* Add your checkout navigation here */ },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Buy Now", style: TextStyle(color: Colors.white, fontSize: 18)),
              Text("₹${widget.product.price * quantity}", style: const TextStyle(color: Colors.white, fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }
}