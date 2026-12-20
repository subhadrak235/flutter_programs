import 'package:flutter/material.dart';

class Mission3Day2Experiment3 extends StatelessWidget {
  const Mission3Day2Experiment3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expanded Experiment")),
      body: Row(
        children: [
          Container(
            width: 100,
            height: 100,
            color: Colors.red,
            child: const Center(
              child: Text("100", style: TextStyle(color: Colors.white)),
            ),
          ),

          Expanded(
            child: Container(
              color: Colors.blue,
              height: 100,
              child: const Center(
                child: Text("Expanded", style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
