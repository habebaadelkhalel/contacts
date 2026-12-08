import 'dart:io';

class ContactModel {
  final String name;
  final String email;
  final String phone;
  final File? image; //علشان لو ال user مخترش صوره

  ContactModel({
    required this.name, required this.email,
    required this.phone, this.image,
  });
}