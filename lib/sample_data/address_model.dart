import 'package:hive/hive.dart';

part 'address_model.g.dart';

@HiveType(typeId: 0) // Ensure this ID is unique in your project
class AddressModel extends HiveObject {
  @HiveField(0) final String name;
  @HiveField(1) final String phoneNumber;
  @HiveField(2) final String city;
  @HiveField(3) final String address;
  @HiveField(4) final String pincode;

  AddressModel({
    required this.name,
    required this.phoneNumber,
    required this.city,
    required this.address,
    required this.pincode,
  });
}