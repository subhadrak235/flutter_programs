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
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int value = 0;

  @override
  Widget build(BuildContext context) {
    print('========== HomePage Build ==========');
    print('HomePage State hash: ${identityHashCode(this)}');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mission 6'),
      ),
      body: Center(
        child: ValueReader(
          value: value,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            value++;
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class ValueReader extends StatefulWidget {
  final int value;

  const ValueReader({
    super.key,
    required this.value,
  });

  @override
  State<ValueReader> createState() => _ValueReaderState();
}

class _ValueReaderState extends State<ValueReader> {
  @override
  void initState() {
    super.initState();

    print('========== ValueReader initState ==========');
    print('State hash: ${identityHashCode(this)}');
  }

  @override
  void didUpdateWidget(covariant ValueReader oldWidget) {
    super.didUpdateWidget(oldWidget);

    print('========== ValueReader didUpdateWidget ==========');
    print('Old value: ${oldWidget.value}');
    print('New value: ${widget.value}');
  }

  @override
  Widget build(BuildContext context) {
    print('========== ValueReader Build ==========');

    print('Widget hash: ${identityHashCode(widget)}');
    print('State hash: ${identityHashCode(this)}');
    print('Context hash: ${identityHashCode(context)}');

    return Text(
      'Value: ${widget.value}',
      key: const ValueKey('value-text'),
    );
  }
}