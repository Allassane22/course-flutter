import 'package:firstapp/loagginPage.dart';
import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:firstapp/MyHomePage.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Loading> {
  final isconnected = false;
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      if (isconnected == true)
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => MyWidget()),
        );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ContactList()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: LoadingIndicator(
          indicatorType: Indicator.ballGridBeat,
          colors: [Colors.orange, Colors.red, Colors.green],
          strokeWidth: 5,
          pathBackgroundColor: Colors.black,
        ),
      ),
    );
  }
}
