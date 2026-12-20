import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: CounterPage(),
    ),
  );
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int count = 0;

  @override
  void initState() {
    super.initState();
    debugPrint("initState()");
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("build()");
    debugPrint("Widget Hash : ${widget.hashCode}");
    debugPrint("Element Hash: ${context.hashCode}");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mission 4"),
      ),
      body: Center(
        child: Text(
          "$count",
          key: const ValueKey("counterText"),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            count++;
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}