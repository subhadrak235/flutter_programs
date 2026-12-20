import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: KeyExperimentPage(),
    );
  }
}

class KeyExperimentPage extends StatefulWidget {
  const KeyExperimentPage({super.key});

  @override
  State<KeyExperimentPage> createState() => _KeyExperimentPageState();
}

class _KeyExperimentPageState extends State<KeyExperimentPage> {
  bool swap = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keys Experiment"),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              setState(() {
                swap = !swap;
              });
            },
            child: const Text("Swap"),
          ),

          const Divider(),

          if (!swap) ...[
            const CounterTile(key: ValueKey("Apple"),title: "Apple"),
            const CounterTile(key: ValueKey("Banana"),title: "Banana"),
          ] else ...[
            const CounterTile(key: ValueKey("Banana"),title: "Banana"),
            const CounterTile(key: ValueKey("Apple"),title: "Apple"),
          ],
        ],
      ),
    );
  }
}

class CounterTile extends StatefulWidget {
  final String title;

  const CounterTile({
    super.key,
    required this.title,
  });

  @override
  State<CounterTile> createState() => _CounterTileState();
}

class _CounterTileState extends State<CounterTile> {
  int count = 0;

  @override
  void initState() {
    super.initState();
    debugPrint("initState() -> ${widget.title}");
  }

  @override
  Widget build(BuildContext context) {
    debugPrint(
      "Build -> ${widget.title} | "
          "State Hash: ${identityHashCode(this)} | "
          "Element Hash: ${context.hashCode}",
    );

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(
          widget.title,
          style: const TextStyle(fontSize: 22),
        ),
        trailing: ElevatedButton(
          onPressed: () {
            setState(() {
              count++;
            });
          },
          child: Text(
            "$count",
            style: const TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}