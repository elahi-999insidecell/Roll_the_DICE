import 'dart:math';
import 'package:flutter/material.dart';

class Dice extends StatefulWidget {
  const Dice({super.key});

  @override
  State<StatefulWidget> createState() {
    return _DiceState();
  }
}

class _DiceState extends State<Dice> {
  int leftdice = 1;
  int rightdice = 1;

  void rollDice() {
    setState(() {
      leftdice = Random().nextInt(6) + 1;
      rightdice = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'ROLL THE DICE',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        SizedBox(width: 20),

        Container(
          margin: EdgeInsets.symmetric(horizontal: 30),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 220, 216, 216),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [BoxShadow(color: Colors.black54)],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset(
                'assets/image/dice-$leftdice.png',
                height: 100,
                width: 100,
              ),
              Image.asset(
                'assets/image/dice-$rightdice.png',
                height: 100,
                width: 100,
              ),
            ],
          ),
        ),
        SizedBox(height: 40),
        ElevatedButton(
          onPressed: rollDice,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            backgroundColor: const Color.fromARGB(255, 223, 214, 227),
            elevation: 15,
          ),
          child: Text('ROLL', style: TextStyle(fontSize: 20)),
        ),
      ],
    );
  }
}
