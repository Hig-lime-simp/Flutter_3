import 'package:flutter/material.dart';

import 'package:flutter_lab3_app/styled_text.dart';

const startAlignment =
    Alignment.topCenter;
const endAlignment =
    Alignment.bottomCenter;

class GradientContainer
    extends StatelessWidget {
  const GradientContainer(
    this.list, {
    super.key,
  });
  final List<Color> list;

  void rollDice() {}

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double
          .infinity, // <- Добавил это
      height: double
          .infinity, // И это добавить
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: list,
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            "assets/images/dice-1.png",
            width: 300,
          ),
          TextButton(
            onPressed: rollDice,
            style: TextButton.styleFrom(
              foregroundColor:
                  const Color.fromARGB(255, 106, 57, 220),
              padding:
                  const EdgeInsets.only(
                    top: 20,
                  ),
              textStyle:
                  const TextStyle(
                    fontSize: 30,
                  ),
            ),
            child: const Text(
              "Roll Dice",
            ),
          ),
        ],
      ),
    );
  }
}
