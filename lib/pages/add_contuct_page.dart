import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:contact_app/controllers/conact_controller.dart';
import 'package:contact_app/models/contact_model.dart';

class ContactFormScreen extends StatelessWidget {
  final ContactModel? contact;
  final int? index;

  ContactFormScreen({super.key, this.contact, this.index});

  final ContactController controller = Get.find<ContactController>();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late final TextEditingController nameController = TextEditingController(
    text: contact?.name ?? '',
  );

  late final TextEditingController phoneController = TextEditingController(
    text: contact?.phone ?? '',
  );

  bool get isEdit => contact != null;

  Future<void> saveContact() async {
    if (!formKey.currentState!.validate()) return;

    final name = nameController.text.trim();
    final phone = phoneController.text.trim();
    Get.back();
    if (isEdit) {
      await controller.updateContact(index!, name, phone);
    } else {
      await controller.addContact(name, phone);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,

      appBar: AppBar(
        title: Text(
          isEdit ? 'Edit Contact' : 'Add Contact',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 25),

              Center(
                child: CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.indigo.shade50,
                  child: Icon(
                    isEdit ? Icons.edit : Icons.person_add,
                    size: 45,
                    color: Colors.indigo,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Contact Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: nameController,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  hintText: 'Enter contact name',
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter contact name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  hintText: 'Enter phone number',
                  prefixIcon: const Icon(Icons.phone_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter phone number';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: saveContact,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Icon(isEdit ? Icons.update : Icons.save),
                  label: Text(
                    isEdit ? 'Update Contact' : 'Save Contact',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
