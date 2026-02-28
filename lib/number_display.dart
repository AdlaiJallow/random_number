import 'package:flutter/material.dart';
import 'package:random_number_display/button_styled.dart';
import 'dart:math';

class NumberDisplay extends StatefulWidget {
  const NumberDisplay({super.key});

  @override
  State<NumberDisplay> createState() => _NumberDisplayState();
}

class _NumberDisplayState extends State<NumberDisplay> {
  int numViewed = 0;

  void showNumber() {
    setState(() {
      numViewed = Random().nextInt(100) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "$numViewed",
            style: TextStyle(fontSize: 50, color: Colors.white),
          ),
          SizedBox(height: 30),
          SizedBox(width: 200, child: ButtonStyled(onPressed: showNumber)),
        ],
      ),
    );
  }
}
