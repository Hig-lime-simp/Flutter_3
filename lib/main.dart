import 'package:flutter/material.dart';
import 'package:flutter_lab3_app/gradient_container.dart';

void main(List<String> args) {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: GradientContainer([
          Colors.deepOrange,
          Colors.redAccent,
        ]),
      ),
    ),
  );
}
