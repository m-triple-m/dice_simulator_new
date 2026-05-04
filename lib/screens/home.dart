import 'dart:math';

import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  int _dice1 = 1;
  int _dice2 = 1;

  late final AnimationController _controller = AnimationController(
    duration: const Duration(milliseconds: 600),
    vsync: this,
  );

  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.bounceOut,
  );

  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
  }

  void rollDie() {
    setState(() {
      _dice1 = Random().nextInt(6) + 1;
      _dice2 = Random().nextInt(6) + 1;
    });
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dice Simulator')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Roll the Dice'),
          Text('Total : ${_dice1 + _dice2}'),
          Text('Dice 1 : ${_dice1}'),
          Text('Dice 2 : ${_dice2}'),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _animation,
                child: Image.asset(
                  'assets/dice/dice${_dice1}.png',
                  height: 100,
                  width: 100,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(width: 20),
              ScaleTransition(
                scale: _animation,
                child: Image.asset(
                  'assets/dice/dice${_dice2}.png',
                  height: 100,
                  width: 100,
                  fit: BoxFit.fill,
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
          GestureDetector(
            onTap: rollDie,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.red.shade700,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  'Roll Dice',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
