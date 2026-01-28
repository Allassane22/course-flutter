import 'package:flutter/material.dart';

class Sayhello extends StatelessWidget {
  const Sayhello({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('salut à tous'),
        backgroundColor: Color.fromARGB(199, 170, 22, 22),
      ),
      body: const Center(
        child: Text(
          'yoshaaaa',
          style: TextStyle(
            fontSize: 25,
            color: Color.fromARGB(200, 200, 200, 1),
          ),
        ),
      ),
    );
  }
}
