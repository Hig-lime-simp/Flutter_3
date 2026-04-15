import 'package:flutter/material.dart';

import 'package:flutter_lab3_app/styled_text.dart';

const startAlignment = Alignment.topCenter;
const endAlignment = Alignment.bottomCenter;

class GradientContainer
    extends StatelessWidget {
      const GradientContainer(this.list, {super.key});
    final List<Color> list;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: list,
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: StyledText("Hello world")
    );
  }
}