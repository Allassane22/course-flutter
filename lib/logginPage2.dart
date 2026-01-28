// TODO Implement this library.
import 'package:firstapp/main.dart';
import 'package:flutter/material.dart';
import 'package:firstapp/MyHomePage.dart';

class MyWidget extends StatelessWidget {
  MyWidget({super.key});
  final usernamelController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Text("welcome to login page"),
          TextField(
            controller: usernamelController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              hintText: "written Log in",
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: passwordController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              hintText: "written Log in",
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              if ((usernamelController.text == "3ii" &&
                      passwordController.text == "P@asser.3ii2025") ||
                  (usernamelController.text == "admin" &&
                      passwordController.text == "Gestion@123.2025") ||
                  (usernamelController.text == "gerant" &&
                      passwordController.text == "gerant.3ii2025")) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (context) =>
                        ContactList(title: usernamelController.text),
                  ),
                );
              } //MaterialPageRoute
              else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("invalid username or password")),
                );
              }
            },
            child: Text("Log in"),
          ),
        ],
      ),
    );
  }
}
