import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool showReader = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('M6 Lifecycle Experiment'),
        ),
        body: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  showReader = !showReader;
                });
              },
              child: Text(
                showReader ? 'Remove Reader' : 'Add Reader',
              ),
            ),

            if (showReader) const ValueReader(),
          ],
        ),
      ),
    );
  }
}

class ValueReader extends StatefulWidget {
  const ValueReader({super.key});

  @override
  State<ValueReader> createState() => _ValueReaderState();
}

class _ValueReaderState extends State<ValueReader> {
  @override
  void initState() {
    super.initState();
    debugPrint('>>> initState | State: ${identityHashCode(this)}');
  }

  @override
  void activate() {
    super.activate();
    debugPrint('>>> activate | State: ${identityHashCode(this)}');
  }

  @override
  void deactivate() {
    debugPrint('>>> deactivate | State: ${identityHashCode(this)}');
    super.deactivate();
  }

  @override
  void dispose() {
    debugPrint('>>> dispose | State: ${identityHashCode(this)}');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('>>> build | State: ${identityHashCode(this)}');

    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        'ValueReader is alive',
        style: TextStyle(fontSize: 20),
      ),
    );
  }
}