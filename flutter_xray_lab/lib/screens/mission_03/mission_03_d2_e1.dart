import 'package:flutter/material.dart';

class Mission3Day2Experiment1 extends StatelessWidget {
  const Mission3Day2Experiment1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Constraints - Experiment 1")),
      body: Center(
        child: SizedBox(
          width: 300,
          child: Container(
            width: 500,
            height: 100,
            color: Colors.red,
            child: const Center(
              child: Text(
                "Container",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}