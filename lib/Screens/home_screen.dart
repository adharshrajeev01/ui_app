import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ui_app/Screens/product_detail_screen.dart';
import 'package:ui_app/sample_data/products.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = ["All", "T-shirts", "Joggers", "Jackets"];
  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Row(
          children: [
            CircleAvatar(backgroundImage: AssetImage('assets/images/myphoto.jpeg'), radius: 20),
            SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Adharsh", style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                Text("adharsh4511@gmail.com", style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Search Bar
            Row(
              children: [
                Expanded(child: TextField(decoration: InputDecoration(hintText: "Search", prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))))),
                const SizedBox(width: 10),
                Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.deepPurpleAccent, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.tune, color: Colors.white)),
              ],
            ),
            const SizedBox(height: 20),

            // Offer Banner
            Container(
              height: 150, width: double.infinity,
              decoration: BoxDecoration(color: const Color(0xFF5A7D8A), borderRadius: BorderRadius.circular(20)),
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Special Offers", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        const Text("Sales up to 20% off", style: TextStyle(color: Colors.white70)),
                        const Spacer(),
                        ElevatedButton(onPressed: () {}, child: const Text("Get Offer")),
                      ],
                    ),
                  ),
                  Image.asset('assets/images/shoes.png', width: 100),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Category Filter
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: InkWell(
                      onTap: () => setState(() => selectedCategory = cat),
                      child: Chip(
                        label: Text(cat),
                        backgroundColor: selectedCategory == cat ? Colors.deepPurpleAccent : Colors.grey[200],
                        labelStyle: TextStyle(color: selectedCategory == cat ? Colors.white : Colors.black),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // Filtered Product Grid
            ValueListenableBuilder(
              valueListenable: Hive.box<Product>('productBox').listenable(),
              builder: (context, Box<Product> box, _) {
                final allProducts = box.values.toList();
                final filteredList = selectedCategory == "All"
                    ? allProducts
                    : allProducts.where((p) => p.category == selectedCategory).toList();

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, childAspectRatio: 0.9, crossAxisSpacing: 10, mainAxisSpacing: 20,
                  ),
                  itemBuilder: (context, index) {
                    final product = filteredList[index];
                    return InkWell(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetailScreen(product: product))),
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(15)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(product.image, height: 100, width: double.infinity, fit: BoxFit.cover),
                                ),
                                Positioned(
                                  top: 0, right: 0,
                                  child: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        product.isFavorite = !product.isFavorite;
                                        product.save();
                                      });
                                    },
                                    icon: Icon(Icons.favorite, color: product.isFavorite ? Colors.red : Colors.grey),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(product.description, style: const TextStyle(fontSize: 12, color: Colors.grey), maxLines: 2, overflow: TextOverflow.ellipsis),
                            const Spacer(),
                            Text("₹${product.price}", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}