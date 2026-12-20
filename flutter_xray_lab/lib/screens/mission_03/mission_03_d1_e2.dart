import 'package:flutter/material.dart';

class Mission3Day1Experiment2 extends StatefulWidget {
  const Mission3Day1Experiment2({super.key});

  @override
  State<Mission3Day1Experiment2> createState() =>
      _Mission3Day1Experiment2State();
}

class _Mission3Day1Experiment2State
    extends State<Mission3Day1Experiment2> {

  int counter = 0;

  @override
  Widget build(BuildContext context) {
    print("build() called");

    return Scaffold(
      appBar: AppBar(
        title: const Text("RenderObject Reuse"),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Text(
              "Counter : $counter",
              style: const TextStyle(fontSize: 24),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  counter++;
                });
              },
              child: const Text("Increment"),
            ),
          ],
        ),
      ),
    );
  }
}