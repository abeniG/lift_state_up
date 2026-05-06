import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:trial_one/counter.dart';
import 'package:trial_one/decreament.dart';
import 'package:trial_one/even_odd.dart';
import 'package:trial_one/increament.dart';
import 'package:trial_one/reset.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int count = 0;

  void increament() {
    setState(() {
      count++;
    });
  }

  void decreament() {
    setState(() {
      count--;
    });
  }

  void reset() {
    setState(() {
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Counter(count: count),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Increament(
                onpressed: increament,
              ),
              Decreament(
                onpressed: decreament,
              )
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          EvenOdd(count: count),
          const SizedBox(
            height: 20,
          ),
          Reset(onpressed: reset)
        ],
      ),
    );
  }
}
