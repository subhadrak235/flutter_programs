import 'package:flutter/material.dart';

class Mission3Day2Experiment5 extends StatelessWidget {
  const Mission3Day2Experiment5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flex"),
      ),
      body:
      Row(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              height: 80,
              color: Colors.red,
            ),
          ),

          Expanded(
            flex: 2,
            child: Container(
              height: 80,
              color: Colors.blue,
            ),
          ),
        ],
      )
    );
  }
}