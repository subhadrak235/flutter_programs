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
    return true;
  }
}

// ============================================================
// APP
// ============================================================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('========== MyApp Build ==========');

    return const MaterialApp(
      home: HomePage(),
    );
  }
}
// ============================================================
// HOME PAGE
// ============================================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int value = 0;

  void incrementValue() {
    setState(() {
      value++;
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('========== HomePage Build ==========');

    return MyData(
      value: value,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('InheritedWidget Experiment'),
        ),
        body: const Center(
          child: ValueReader(),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: incrementValue,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
// ============================================================
// VALUE READER
// ============================================================

class ValueReader extends StatefulWidget {
  const ValueReader({super.key});

  @override
  State<ValueReader> createState() => _ValueReaderState();
}

class _ValueReaderState extends State<ValueReader> {
  @override
  void initState() {
    super.initState();

    debugPrint('========== ValueReader initState ==========');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    debugPrint('========== ValueReader didChangeDependencies ==========');
  }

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

  @override
  void dispose() {
    debugPrint('========== ValueReader dispose ==========');

    super.dispose();
  }
}