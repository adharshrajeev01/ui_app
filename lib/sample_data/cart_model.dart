import 'package:hive/hive.dart';
import 'products.dart';

part 'cart_model.g.dart';

@HiveType(typeId: 1)
class CartModel extends HiveObject {
  @HiveField(0) final Product product;
  @HiveField(1) int quantity;

  CartModel({required this.product, required this.quantity});
}