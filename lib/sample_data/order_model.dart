import 'package:hive/hive.dart';

part 'order_model.g.dart';

@HiveType(typeId: 2)
class OrderModel extends HiveObject {

  @HiveField(0)
  final int productId;


  @HiveField(1)
  final int quantity;

  @HiveField(2)
  final DateTime orderDate;

  OrderModel({
    required this.productId,
    required this.quantity,
    required this.orderDate,

  });
}