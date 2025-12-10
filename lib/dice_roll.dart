import 'package:flutter/material.dart';
import 'dart:math';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => _DiceRoller();
}

class _DiceRoller extends State<DiceRoller> {
  var _activeDiceImage = 'assets/images/dice3.png';
  final _randomizer = Random();

  void rollDice() {
    setState(() {
      var diceNumber = _randomizer.nextInt(6) + 1;
      _activeDiceImage = 'assets/images/dice$diceNumber.png';
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(_activeDiceImage, width: 200),
        SizedBox(height: 30),
        ElevatedButton(
          style: ElevatedButton.styleFrom(padding: EdgeInsets.all(25)),
          onPressed: rollDice,
          child: Text('Roll Dice', style: TextStyle(fontSize: 25)),
        ),
      ],
    );
  }
}
