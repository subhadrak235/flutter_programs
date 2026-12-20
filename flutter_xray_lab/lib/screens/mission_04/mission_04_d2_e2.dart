import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ParentWidget(),
    ),
  );
}

class ParentWidget extends StatefulWidget {
  const ParentWidget({super.key});

  @override
  State<ParentWidget> createState() => _ParentWidgetState();
}

class _ParentWidgetState extends State<ParentWidget> {
  Key currentKey = const ValueKey("counter");

  @override
  Widget build(BuildContext context) {
    print("\n========== Parent build() ==========");

    return Scaffold(
      appBar: AppBar(
        title: const Text("UniqueKey Experiment"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          CounterWidget(
            key: currentKey,
          ),

          const SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              setState(() {
                currentKey = UniqueKey();
              });
            },
            child: const Text("Reset Widget"),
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
  int count = 0;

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
    print("\n========== Counter build() ==========");
    print("Widget Hash : ${widget.hashCode}");
    print("Element Hash: ${context.hashCode}");
    print("State Hash  : ${hashCode}");
    print("Counter     : $count");

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Text(
            "$count",
            style: const TextStyle(
              fontSize: 40,
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              setState(() {
                count++;
              });
            },
            child: const Text("+"),
          ),
        ],
      ),
    );
  }
}