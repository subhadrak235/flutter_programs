import 'package:flutter/material.dart';

class Mission02BuildContext extends StatefulWidget {
  const Mission02BuildContext({super.key});

  @override
  State<Mission02BuildContext> createState() => _Mission02BuildContextState();
}

class _Mission02BuildContextState extends State<Mission02BuildContext> {
  @override
  Widget build(BuildContext context) {
    print("========== PAGE BUILD ==========");
    print("Page Context Hash : ${identityHashCode(context)}");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mission 2 - Builder Context"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Context Experiment",
              style: TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 30),

            Builder(
              builder: (context) {
                print(
                  "Builder Context Hash : ${identityHashCode(context)}",
                );

                return ElevatedButton(
                  onPressed: () {
                    print(
                      "Button Context Hash : ${identityHashCode(context)}",
                    );
                  },
                  child: const Text("Inside Builder"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
