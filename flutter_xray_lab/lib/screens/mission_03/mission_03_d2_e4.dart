import 'package:flutter/material.dart';

class Mission3Day2Experiment4 extends StatelessWidget {
  const Mission3Day2Experiment4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expanded vs Flexible"),
      ),
      body: Row(
        children: [
          Container(
            width: 100,
            height: 80,
            color: Colors.red,
            child: const Center(
              child: Text(
                "100",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),

          Flexible(
            child: Container(
              width: 50,
              height: 80,
              color: Colors.green,
              child: const Center(
                child: Text(
                  "50",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}