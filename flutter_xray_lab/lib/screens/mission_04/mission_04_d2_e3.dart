import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GlobalKeyExperiment(),
    ),
  );
}

class GlobalKeyExperiment extends StatefulWidget {
  const GlobalKeyExperiment({super.key});

  @override
  State<GlobalKeyExperiment> createState() => _GlobalKeyExperimentState();
}

class _GlobalKeyExperimentState extends State<GlobalKeyExperiment> {
  bool moveRight = false;

  final GlobalKey counterKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    print("\n========== Parent Build ==========");

    return Scaffold(
      appBar: AppBar(
        title: const Text("GlobalKey Experiment"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            moveRight = !moveRight;
          });
        },
        child: const Icon(Icons.swap_horiz),
      ),
      body: Row(
        children: [

          Expanded(
            child: Container(
              color: Colors.blue.shade50,
              child: moveRight
                  ? const SizedBox()
                  : CounterWidget(key: counterKey),
            ),
          ),

          Expanded(
            child: Container(
              color: Colors.green.shade50,
              child: moveRight
                  ? CounterWidget(key: counterKey)
                  : const SizedBox(),
            ),
          ),
        ],
      ),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int counter = 0;

  @override
  void initState() {
    super.initState();
    print("\n========== initState() ==========");
  }

  @override
  void dispose() {
    print("\n========== dispose() ==========");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("\n========== Counter Build ==========");
    print("Widget Hash : ${widget.hashCode}");
    print("Element Hash: ${context.hashCode}");
    print("State Hash  : ${hashCode}");
    print("Counter     : $counter");

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            "$counter",
            style: const TextStyle(fontSize: 40),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              setState(() {
                counter++;
              });
            },
            child: const Text("+"),
          ),
        ],
      ),
    );
  }
}