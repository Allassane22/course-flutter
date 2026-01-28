import 'package:flutter/material.dart';

class Contact {
  String name;
  String phones;
  String photo;
  Contact({required this.name, required this.phones, this.photo});
}

class ListContacte extends StatefulWidget {
  const ListContacte({super.key});

  @override
  State<ListContacte> createState() => _ListContacteState();
}

class _ListContacteState extends State<ListContacte> {
  List<Contact> contacts = [
    Contact(name: "oumar", phones: "94472223", photo: "assets/images/user.png"),
    Contact(name: "Allassane", phones: '74448155'),
    Contact(name: "ousmane", phones: "96472223"),
    Contact(name: "Abba", phones: '78448155'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      appBar: AppBar(
        title: Text("Contats locaux", style: TextStyle(color: Colors.white)),
        backgroundColor: Color.fromARGB(255, 5, 13, 16),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return Container(
            child: ListTile(
              leading: contact.photo != null
                  ? CircleAvatar(backgroundImage: (contact.photo=), radius: 25)
                  : CircleAvatar(radius: 25),
              title: Text(
                contact.name,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                contact.phones,
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}
