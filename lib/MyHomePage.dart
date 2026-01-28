import 'package:firstapp/components/Textfield.dart';
import 'package:firstapp/components/button.dart';
import 'package:firstapp/contact.detail.dart';
import 'package:flutter/material.dart';
import 'Model/contact.dart';

class ContactList extends StatefulWidget {
  const ContactList({super.key});

  @override
  State<ContactList> createState() => _ContactListState();
}

class _ContactListState extends State<ContactList> {
  List<Contact> contacts = [
    Contact(
      "Alice",
      "bouare",
      "123-456-7890",
      "data:image/png;base64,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",
    ),
    Contact(
      "Bob",
      "bouare",
      "987-654-3210",
      "data:image/png;base64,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",
    ),
    Contact(
      "Charlie",
      "bouare",
      "555-555-5555",
      "data:image/png;base64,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",
    ),
  ];
  var variable = true;
  final userFirstNameControlleur = TextEditingController();
  final userSecondNameControlleur = TextEditingController();
  final userPhoneNumber = TextEditingController();
  final userImage = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Liste de Context'),
        backgroundColor: Colors.blueAccent,
        actions: [
          InkWell(
            onTap: () => {
              setState(() {
                variable = false;
              }),
              print(variable),
            },
            child: Icon(Icons.add),
          ),
        ],
      ),

      body: variable
          ? showListview()
          : Container(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      //logo
                      Icon(Icons.lock, size: 100),

                      SizedBox(height: 50),

                      //welcome back message
                      Text("lets create an account for you"),

                      SizedBox(height: 25),

                      //first name textfield
                      MyTextfield(
                        controller: userFirstNameControlleur,
                        hintText: "first name",
                        obscuredText: false,
                      ),

                      SizedBox(height: 10),

                      // secon name textfield
                      MyTextfield(
                        controller: userSecondNameControlleur,
                        hintText: "second name",
                        obscuredText: false,
                      ),

                      SizedBox(height: 10),

                      // phone number textfield
                      MyTextfield(
                        controller: userPhoneNumber,
                        hintText: "phone number",
                        obscuredText: false,
                      ),

                      SizedBox(height: 10),

                      // URl image textfield
                      MyTextfield(
                        controller: userImage,
                        hintText: "url image",
                        obscuredText: false,
                      ),

                      SizedBox(height: 10),

                      //sing in button
                      MyButton(
                        text: "Sing up",
                        onTap: () {
                          if (userFirstNameControlleur.text.isEmpty ||
                              userSecondNameControlleur.text.isEmpty ||
                              userPhoneNumber.text.isEmpty ||
                              userImage.text.isEmpty) {
                            print("veuillez remplir tous les champs");
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "veuillez remplir tous les champs",
                                ),
                              ),
                            );
                          } else {
                            Contact contact = Contact(
                              userFirstNameControlleur.text,
                              userSecondNameControlleur.text,
                              userPhoneNumber.text,
                              userImage.text,
                            );

                            variable = true;
                            contacts.add(contact);
                            setState(() {});
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget showListview() {
    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        return InkWell(
          onDoubleTap: () => {
            contacts.remove(contacts[index]),
            setState(() {}),
          },
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => ContactDetail(contact: contacts[index]),
              ),
            );
          },
          child: Card(
            elevation: 10,
            child: ListTile(
              leading: Image.network(contacts[index].photo),
              title: Text(
                contacts[index].firstName + " " + contacts[index].secondName,
              ),
              subtitle: Text(contacts[index].number),
            ),
          ),
        );
      },
    );
  }
}
