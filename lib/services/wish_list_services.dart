import 'package:hive_flutter/hive_flutter.dart';
import '../sample_data/wishlist_model.dart';
import '../sample_data/products.dart';

class WishlistService {
  static Box<WishlistModel> get wishlistBox => Hive.box<WishlistModel>('wishlist');

  static Future<void> add(Product product) async {
    bool exists = wishlistBox.values.any((item) => item.product.id == product.id);
    if (!exists) await wishlistBox.add(WishlistModel(product: product));
  }

  static Future<void> remove(Product product) async {
    final keys = wishlistBox.keys.where((k) => wishlistBox.get(k)!.product.id == product.id);
    for (var key in keys) await wishlistBox.delete(key);
  }
}