import 'package:contact_app/controllers/conact_controller.dart';
import 'package:contact_app/models/contact_model.dart';
import 'package:contact_app/pages/add_contuct_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Delete Confirmation
  void confirmDelete(int index) {
    final controller = Get.find<ContactController>();

    Get.defaultDialog(
      title: 'Delete Contact',
      middleText: 'Are you sure you want to delete?',

      textCancel: 'Cancel',

      textConfirm: 'Delete',

      confirmTextColor: Colors.white,

      onConfirm: () {
        Get.back();
        controller.deleteContact(index);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ContactController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Contacts',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Obx(() {
        if (controller.contacts.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.contacts, size: 70, color: Colors.grey),

                SizedBox(height: 10),

                Text(
                  'No Contacts Found',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),

          itemCount: controller.contacts.length,

          itemBuilder: (context, index) {
            final contact = controller.contacts[index];

            return Card(
              color: Colors.white,
              elevation: 1,
              margin: const EdgeInsets.only(bottom: 10),

              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.indigo.shade50,
                  child: Text(
                    contact.name[0].toUpperCase(),
                    style: const TextStyle(
                      color: Colors.indigo,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                title: Text(
                  contact.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                subtitle: Text(contact.phone),

                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.to(
                          () =>
                              ContactFormScreen(contact: contact, index: index),
                        );
                      },
                      icon: const Icon(Icons.edit, color: Colors.blue),
                    ),

                    IconButton(
                      onPressed: () {
                        confirmDelete(index);
                      },
                      icon: const Icon(Icons.delete, color: Colors.red),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.to(() => ContactFormScreen());
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Contact'),
      ),
    );
  }
}
