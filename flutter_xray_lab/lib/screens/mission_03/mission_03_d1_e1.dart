import 'package:flutter/material.dart';

class Mission3Day1Experiment1 extends StatelessWidget {
  const Mission3Day1Experiment1({super.key});

  @override
  Widget build(BuildContext context) {
    print("Widget build called");

    return Scaffold(
      appBar: AppBar(
        title: const Text("RenderObject Inspector"),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.android, size: 70),

            const SizedBox(height: 20),

            const Text(
              "Hello Flutter",
              style: TextStyle(fontSize: 24),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                print("Button Clicked");
              },
              child: const Text("Click"),
            ),
          ],
        ),
      ),
    );
  }
}