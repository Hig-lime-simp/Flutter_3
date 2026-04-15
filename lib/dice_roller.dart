import 'package:flutter/material.dart';
import 'dart:math';

final randomizer = Random(); // ← один объект на весь файл

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<StatefulWidget> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var currentDiceRoll = 2; // ← храним число, а не путь

  String get diceImage => 'assets/images/dice-$currentDiceRoll.png';

  void rollDice() {
    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1; // 1..6
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          diceImage, // ← динамический путь
          width: 300,
        ),
        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            foregroundColor: Colors.lime,
            padding: const EdgeInsets.only(top: 20),
            textStyle: const TextStyle(fontSize: 30),
          ),
          child: const Text("Roll Dice"),
        ),
      ],
    );
  }
}