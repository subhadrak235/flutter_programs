import 'package:flutter/material.dart';

class Mission3Day1Experiment3 extends StatefulWidget {
  const Mission3Day1Experiment3({super.key});

  @override
  State<Mission3Day1Experiment3> createState() =>
      _Mission3Day1Experiment3State();
}

class _Mission3Day1Experiment3State
    extends State<Mission3Day1Experiment3> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    print("===== PAGE BUILD =====");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Rebuild vs Repaint"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Builder(
              builder: (context) {
                print("Counter Widget Build");
                return Text(
                  "Counter : $counter",
                  style: const TextStyle(fontSize: 28),
                );
              },
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  counter++;
                });
              },
              child: const Text("Increment"),
            ),

            const SizedBox(height: 40),

            const RepaintBoundary(
              child: BigLogo(),
            ),
          ],
        ),
      ),
    );
  }
}

class BigLogo extends StatelessWidget {
  const BigLogo({super.key});

  @override
  Widget build(BuildContext context) {
    print("BigLogo Build");

    return const FlutterLogo(
      size: 180,
    );
  }
}