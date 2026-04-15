import 'package:flutter/material.dart';

import 'package:flutter_lab3_app/styled_text.dart';

const startAlignment = Alignment.topCenter;
const endAlignment = Alignment.bottomCenter;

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
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: StyledText("Hello world")
    );
  }
}
