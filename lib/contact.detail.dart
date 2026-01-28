import 'package:flutter/material.dart';
import 'Model/contact.dart';

class ContactDetail extends StatelessWidget {
  const ContactDetail({super.key, required this.contact});
  final Contact contact;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(contact.firstName), centerTitle: true),
    );
  }
}
