import 'package:flutter/material.dart';
import 'package:random_number_display/number_display.dart';

class GradientDesign extends StatefulWidget {
  const GradientDesign({super.key});

  @override
  State<GradientDesign> createState() => _GradientDesignState();
}

class _GradientDesignState extends State<GradientDesign> {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Colors.redAccent, Colors.blueAccent],
        ),
      ),
      child: NumberDisplay(),
    );
  }
}
