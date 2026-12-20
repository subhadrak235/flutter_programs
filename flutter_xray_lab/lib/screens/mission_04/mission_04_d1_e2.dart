import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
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
    debugPrint("========== initState() ==========");
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("\n========== CounterPage build() ==========");
    debugPrint("CounterPage Widget Hash : ${widget.hashCode}");
    debugPrint("CounterPage Element Hash: ${context.hashCode}");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mission 4"),
      ),
      body: Center(
        child: CounterText(
          count: count,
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

class CounterText extends StatelessWidget {
  final int count;

  const CounterText({
    super.key,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint("CounterText Widget Hash : ${hashCode}");
    debugPrint("CounterText Element Hash: ${context.hashCode}");

    return Text(
      "$count",
      style: const TextStyle(fontSize: 40),
    );
  }
}