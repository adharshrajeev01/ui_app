import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../sample_data/cart_model.dart';
import '../sample_data/order_model.dart';
import 'order_history_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<CartModel>('cartBox').listenable(),
        builder: (context, Box<CartModel> box, _) {
          double total = box.values.fold(0, (sum, item) => sum + (item.product.price * item.quantity));

          if (box.isEmpty) {
            return const Center(child: Text("Your cart is empty.", style: TextStyle(fontSize: 18)));
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: box.length,
                  itemBuilder: (context, index) {
                    final item = box.getAt(index)!;
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            item.product.image,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported),
                          ),
                        ),
                        title: Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("₹${item.product.price} x ${item.quantity}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline, color: Colors.grey),
                              onPressed: () => item.quantity > 1 ? (item.quantity--, item.save()) : box.deleteAt(index),
                            ),
                            Text("${item.quantity}", style: const TextStyle(fontWeight: FontWeight.bold)),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline, color: Colors.deepPurple),
                              onPressed: () => (item.quantity++, item.save()),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.deepPurple,
                  ),
                  onPressed: () async {
                    final cartBox = Hive.box<CartModel>('cartBox');
                    final orderBox = Hive.box<OrderModel>('ordersBox');

                    // Save to Orders
                    for (var item in cartBox.values) {
                      await orderBox.add(OrderModel(
                        productId: item.product.id,
                        quantity: item.quantity,
                        orderDate: DateTime.now(),
                      ));
                    }

                    // Clear and Navigate
                    await cartBox.clear();

                    // If you want a back button, use push instead of pushReplacement
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const OrderHistoryScreen()),
                    );
                  },
                  child: Text("Buy Now - ₹${total.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}