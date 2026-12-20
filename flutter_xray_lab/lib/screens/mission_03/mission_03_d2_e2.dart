import 'package:flutter/material.dart';

class Mission3Day2Experiment2 extends StatelessWidget {
  const Mission3Day2Experiment2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tight vs Loose Constraints")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Inside Center"),

          Center(
            child: Container(
              width: 120,
              height: 60,
              color: Colors.red,
            ),
          ),

          const SizedBox(height: 40),

          const Text("Inside SizedBox"),

          SizedBox(
            width: 300,
            child: Container(
              width: 120,
              height: 60,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}