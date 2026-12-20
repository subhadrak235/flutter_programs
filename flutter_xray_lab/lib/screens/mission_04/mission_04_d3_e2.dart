import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ============================================================
// INHERITED WIDGET
// ============================================================

class MyData extends InheritedWidget {
  final int value;

  const MyData({
    super.key,
    required this.value,
    required super.child,
  });

  static MyData of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<MyData>()!;
  }

  @override
  bool updateShouldNotify(MyData oldWidget) {
    return value != oldWidget.value;
  }
}

// ============================================================
// APP
// ============================================================

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int value = 0;

  void incrementValue() {
    setState(() {
      value++;
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('========== MyApp Build ==========');

    return MaterialApp(
      home: MyData(
        value: value,
        child: HomePage(
          onIncrement: incrementValue,
        ),
      ),
    );
  }
}

// ============================================================
// HOME PAGE
// ============================================================

class HomePage extends StatelessWidget {
  final VoidCallback onIncrement;

  const HomePage({
    super.key,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint('========== HomePage Build ==========');

    return Scaffold(
      appBar: AppBar(
        title: const Text('InheritedWidget Experiment'),
      ),
      body: const Center(
        child: ValueReader(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onIncrement,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ============================================================
// VALUE READER
// ============================================================

class ValueReader extends StatelessWidget {
  const ValueReader({super.key});

  @override
  Widget build(BuildContext context) {
    final data = MyData.of(context);

    debugPrint(
      '========== ValueReader Build ==========\n'
          'Value: ${data.value}',
    );

    return Text(
      'Value: ${data.value}',
      style: const TextStyle(fontSize: 30),
    );
  }
}