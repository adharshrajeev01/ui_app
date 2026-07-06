import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../sample_data/order_model.dart';
import '../sample_data/products.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productBox = Hive.box<Product>('productBox');

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<OrderModel>('ordersBox').listenable(),
        builder: (context, Box<OrderModel> box, _) {
          if (box.isEmpty) {
            return const Center(child: Text("No orders found."));
          }

          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final order = box.getAt(index)!;

              // This finds the full product data based on the ID stored in your order
              final product = productBox.values.firstWhere(
                    (p) => p.id == order.productId,
                orElse: () => Product(
                    id: 0,
                    name: "Not Found",
                    image: "assets/images/placeholder.png",
                    price: 0.0,
                    description: "",
                    category: "",
                    rating: 0.0,
                    stock: 0,
                    isFavorite: false,
                    brand: "N/A"
                ),
              );

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(product.image, width: 50, height: 50, fit: BoxFit.cover),
                  ),
                  title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Placed: ${order.orderDate.toString().split(' ')[0]}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Qty: ${order.quantity}"),
                      const SizedBox(width: 8),
                      // CHANGED: Replaced IconButton with TextButton for a text-based "Cancel"
                      TextButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Cancel Order"),
                              content: const Text("Are you sure you want to cancel this order?"),
                              actions: [
                                TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text("No")
                                ),
                                TextButton(
                                  onPressed: () {
                                    box.deleteAt(index);
                                    Navigator.pop(context);
                                  },
                                  child: const Text("Yes", style: TextStyle(color: Colors.red)),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text("Cancel the order", style: TextStyle(color: Colors.red)),
                      ),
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