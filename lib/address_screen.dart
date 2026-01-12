import 'package:flutter/material.dart';
import 'address_screen.dart';


class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final houseController = TextEditingController();
  final areaController = TextEditingController();
  final cityController = TextEditingController();
  final pincodeController = TextEditingController();

  List<Map<String, String>> savedAddresses = [];

  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Delivery Address"),
        backgroundColor: Colors.green,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [

              // ---------- FORM ----------
              Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: "Full Name"),
                      validator: (v) => v!.isEmpty ? "Required" : null,
                    ),
                    TextFormField(
                      controller: phoneController,
                      decoration: const InputDecoration(labelText: "Phone Number"),
                      keyboardType: TextInputType.phone,
                      validator: (v) => v!.length != 10 ? "Enter valid 10-digit number" : null,
                    ),
                    TextFormField(
                      controller: houseController,
                      decoration: const InputDecoration(labelText: "House / Flat / Building"),
                      validator: (v) => v!.isEmpty ? "Required" : null,
                    ),
                    TextFormField(
                      controller: areaController,
                      decoration: const InputDecoration(labelText: "Area / Street"),
                      validator: (v) => v!.isEmpty ? "Required" : null,
                    ),
                    TextFormField(
                      controller: cityController,
                      decoration: const InputDecoration(labelText: "City"),
                      validator: (v) => v!.isEmpty ? "Required" : null,
                    ),
                    TextFormField(
                      controller: pincodeController,
                      decoration: const InputDecoration(labelText: "Pincode"),
                      keyboardType: TextInputType.number,
                      validator: (v) => v!.length != 6 ? "Enter valid 6-digit pincode" : null,
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.all(14),
                        ),
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            setState(() {
                              savedAddresses.add({
                                "name": nameController.text,
                                "phone": phoneController.text,
                                "house": houseController.text,
                                "area": areaController.text,
                                "city": cityController.text,
                                "pincode": pincodeController.text,
                              });

                              nameController.clear();
                              phoneController.clear();
                              houseController.clear();
                              areaController.clear();
                              cityController.clear();
                              pincodeController.clear();
                            });

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Address Saved Successfully")),
                            );
                          }
                        },
                        child: const Text(
                          "Save Address",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Divider(),

              const SizedBox(height: 10),

              // ---------- SAVED ADDRESSES LIST ----------
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: savedAddresses.length,
                itemBuilder: (context, index) {
                  final a = savedAddresses[index];
                  return Card(
                    child: ListTile(
                      leading: Radio(
                        value: index,
                        groupValue: selectedIndex,
                        onChanged: (value) {
                          setState(() {
                            selectedIndex = value!;
                          });
                        },
                      ),
                      title: Text("${a["house"]}, ${a["area"]}"),
                      subtitle: Text("${a["city"]} - ${a["pincode"]}\n${a["name"]} | ${a["phone"]}"),
                      isThreeLine: true,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
