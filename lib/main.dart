import 'package:dice_app/dice.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key}); // stateless widget demands a key
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      //used const before material app jaate reuse kora jay material app k
      title: 'DICE ROLLING APP',
      home: DiceScreen(),
    );
  }
}

class DiceScreen extends StatelessWidget {
  const DiceScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: const RadialGradient(
              colors: [Colors.purpleAccent, Colors.purple, Colors.deepPurple],

              center: Alignment.center,
              radius: 1.5,
            ),
          ),

          child: Dice(),
        ),
      ),
    );
  }
}
