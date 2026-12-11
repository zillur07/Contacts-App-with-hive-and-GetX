import 'package:contact_app/models/contact_model.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class ContactController extends GetxController {
  final Box<ContactModel> box = Hive.box<ContactModel>('contacts');

  RxList<ContactModel> contacts = <ContactModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    getContacts();
  }

  // Get All Contacts
  void getContacts() {
    contacts.assignAll(box.values.toList());
  }

  Future<void> addContact(String name, String phone) async {
    if (name.isEmpty || phone.isEmpty) {
      Get.snackbar('Error', 'Please enter all fields');
      return;
    }

    final contact = ContactModel(name: name, phone: phone);

    await box.add(contact);

    getContacts();

    Get.snackbar('Success', 'Contact added successfully');
  }

  Future<void> updateContact(int index, String name, String phone) async {
    if (name.isEmpty || phone.isEmpty) {
      Get.snackbar('Error', 'Please enter all fields');
      return;
    }

    final contact = ContactModel(name: name, phone: phone);

    await box.putAt(index, contact);

    getContacts();

    Get.snackbar('Success', 'Contact updated successfully');
  }

  // Delete Contact
  Future<void> deleteContact(int index) async {
    await box.deleteAt(index);

    getContacts();

    Get.snackbar('Success', 'Contact deleted successfully');
  }
}
