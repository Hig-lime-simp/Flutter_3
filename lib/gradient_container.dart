import 'package:flutter/material.dart';

class GradientContainer
    extends StatelessWidget {
      const GradientContainer({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.deepOrange,
            Colors.redAccent,
          ],
          begin: AlignmentGeometry
              .topCenter,
          end: AlignmentGeometry
              .bottomCenter,
        ),
      ),
      child: Center(
        child: Text(
          "Hello world",
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
          ),
        ),
      ),
    );
  }
}
