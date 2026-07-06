import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../sample_data/address_model.dart';

class EditAddressScreen extends StatefulWidget {
  final AddressModel address;
  final int index;
  const EditAddressScreen({super.key, required this.address, required this.index});

  @override
  State<EditAddressScreen> createState() => _EditAddressScreenState();
}

class _EditAddressScreenState extends State<EditAddressScreen> {
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController cityController;
  late TextEditingController pinController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.address.name);
    phoneController = TextEditingController(text: widget.address.phoneNumber);
    addressController = TextEditingController(text: widget.address.address);
    cityController = TextEditingController(text: widget.address.city);
    pinController = TextEditingController(text: widget.address.pincode);
  }

  Future<void> updateAddress() async {
    final box = Hive.box<AddressModel>('addressBox');
    await box.putAt(widget.index, AddressModel(
      name: nameController.text.trim(),
      phoneNumber: phoneController.text.trim(),
      city: cityController.text.trim(),
      address: addressController.text.trim(),
      pincode: pinController.text.trim(),
    ));
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Address")),
      body: SingleChildScrollView(padding: const EdgeInsets.all(15), child: Column(children: [
        TextField(controller: nameController, decoration: const InputDecoration(labelText: "Full Name", border: OutlineInputBorder())),
        const SizedBox(height: 15),
        TextField(controller: phoneController, decoration: const InputDecoration(labelText: "Phone", border: OutlineInputBorder())),
        const SizedBox(height: 15),
        TextField(controller: addressController, maxLines: 3, decoration: const InputDecoration(labelText: "Address", border: OutlineInputBorder())),
        const SizedBox(height: 15),
        TextField(controller: cityController, decoration: const InputDecoration(labelText: "City", border: OutlineInputBorder())),
        const SizedBox(height: 15),
        TextField(controller: pinController, decoration: const InputDecoration(labelText: "Pincode", border: OutlineInputBorder())),
        const SizedBox(height: 25),
        ElevatedButton(onPressed: updateAddress, child: const Text("Update Address")),
      ])),
    );
  }
}