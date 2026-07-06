import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../sample_data/address_model.dart';
import 'add_address_screen.dart';
import 'edit_address_screen.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Addresses")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddAddressScreen())),
        child: const Icon(Icons.add),
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<AddressModel>('addressBox').listenable(),
        builder: (context, Box<AddressModel> box, _) {
          if (box.isEmpty) return const Center(child: Text("No saved address"));
          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final addr = box.getAt(index)!;
              return Card(
                child: ListTile(
                  title: Text(addr.name),
                  subtitle: Text("${addr.address}, ${addr.city}"),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(icon: const Icon(Icons.edit), onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => EditAddressScreen(address: addr, index: index)));
                    }),
                    IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => box.deleteAt(index)),
                  ]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}