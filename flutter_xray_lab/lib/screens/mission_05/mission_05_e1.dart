
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print('========== MyApp Build ==========');

    return const MaterialApp(
      home: M5Experiment(),
    );
  }
}

class M5Experiment extends StatefulWidget {
  const M5Experiment({super.key});

  @override
  State<M5Experiment> createState() => _M5ExperimentState();
}

class _M5ExperimentState extends State<M5Experiment> {
  int value = 0;
  int unrelatedCounter = 0;

  @override
  Widget build(BuildContext context) {
    print('========== Parent Build ==========');

    return Scaffold(
      appBar: AppBar(
        title: const Text('M5 InheritedWidget Experiment'),
      ),

      body: MyData(
        value: value,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ValueReader(),
            SizedBox(height: 20),
            NonDependentWidget(),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Unrelated counter: $unrelatedCounter'),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      value++;
                    });
                  },
                  child: const Text('Change Data'),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      unrelatedCounter++;
                    });
                  },
                  child: const Text('Unrelated'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}