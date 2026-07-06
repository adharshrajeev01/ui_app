import 'package:hive/hive.dart';
import 'products.dart';

part 'wishlist_model.g.dart';

@HiveType(typeId: 1) // Ensure unique IDs
class WishlistModel extends HiveObject {
  @HiveField(0)
  final Product product;

  WishlistModel({required this.product});
}