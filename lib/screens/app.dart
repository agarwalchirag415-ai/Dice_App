import 'package:dice_app/screens/dice_app_screen.dart';
import 'package:flutter/material.dart';


class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Dice App",
      home: DiceAppScreen()
    );
  }
}