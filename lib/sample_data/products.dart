import 'package:hive/hive.dart';

part 'products.g.dart'; // Ensure this exists

@HiveType(typeId: 3)
class Product extends HiveObject {
  @HiveField(0) final int id;
  @HiveField(1) final String name;
  @HiveField(2) final String image;
  @HiveField(3) final double price;
  @HiveField(4) final String category;
  @HiveField(5) final String description;
  @HiveField(6) final double rating;
  @HiveField(7) final int stock;
  @HiveField(8) final String brand;
  @HiveField(9) bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.category,
    required this.description,
    required this.rating,
    required this.stock,
    required this.brand,
    this.isFavorite = false,
  });
}

// Global list for initialization
final List<Product> products = [
  Product(
    id: 1,
    name: 'Audio Array C40 mic',
    image: 'assets/images/mic.jpg',
    price: 1499.0,
    category: 'Electronics',
    description: 'Best baggy ever.',
    rating: 4.5,
    stock: 25,
    brand: 'Audio array Mic',
  ),
  Product(
    id: 2,
    name: 'Laptop',
    image: 'assets/images/laptop.png',
    price: 89699.0,
    category: 'Devices',
    description: 'Best branded laptop.',
    rating: 4.3,
    stock: 18,
    brand: 'Asus',
  ),
  Product(
    id: 3,
    name: 'Soldering Machine',
    image: 'assets/images/solder.jpg',
    price: 800.0,
    category: 'Electronics',
    description: 'Professional soldering machine.',
    rating: 4.7,
    stock: 12,
    brand: 'Sakthi',
  ),
  Product(
    id: 4,
    name: 'Samsung S26 Ultra',
    image: 'assets/images/samsung.jpg',
    price: 160050.0,
    category: 'Mobile',
    description: 'Samsung smartphone.',
    rating: 4.4,
    stock: 15,
    brand: 'Samsung S26 Ultra',
  ),
  Product(
    id: 5,
    name: 'Rolex Watch',
    image: 'assets/images/rolex.jpg',
    price: 49849.0,
    category: 'Watch',
    description: 'Premium luxury watch.',
    rating: 4.8,
    stock: 8,
    brand: 'Rolex',
  ),
  Product(
    id: 6,
    name: 'Audio Array Headphone',
    image: 'assets/images/headphone.jpg',
    price: 3499.0,
    category: 'Electronics',
    description: 'Best for studios.',
    rating: 4.2,
    stock: 10,
    brand: 'Audio array',
  ),
];