import 'package:flutter/material.dart';
import 'dart:math';


class DiceAppScreen extends StatefulWidget {
  const DiceAppScreen({super.key});

  @override
  State<DiceAppScreen> createState() => _DiceAppScreenState();
}

class _DiceAppScreenState extends State<DiceAppScreen> {

  int currentIndex = 1;
  var random = Random();

  void _rollDice() {
    setState(() {
      currentIndex = random.nextInt(6);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        title: Text("Roll Dice App", style: TextStyle(color: Colors.black),),
        
      ),body: Center(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("$currentIndex", textAlign: TextAlign.center, style: TextStyle(color: Colors.black, fontSize: 24, fontStyle: FontStyle.italic),),
              ElevatedButton(onPressed: _rollDice, child: Text('Roll Dice'))
            ],
          ),
      )
    );
  }
}