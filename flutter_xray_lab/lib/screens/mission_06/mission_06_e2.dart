import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ReconciliationPage(),
    );
  }
}

class ReconciliationPage extends StatefulWidget {
  const ReconciliationPage({super.key});

  @override
  State<ReconciliationPage> createState() => _ReconciliationPageState();
}

class _ReconciliationPageState extends State<ReconciliationPage> {
  int mode = 0;

  @override
  Widget build(BuildContext context) {
    print('\n========== Parent Build ==========');

    Widget child;

    if (mode == 0) {
      child = const ValueReader(
        value: 0,
        key: ValueKey('reader'),
      );
    } else if (mode == 1) {
      child = const ValueReader(
        value: 1,
        key: ValueKey('reader'),
      );
    } else if (mode == 2) {
      child = const ValueReader(
        value: 2,
        key: ValueKey('reader-NEW'),
      );
    } else {
      child = const AnotherReader(
        key: ValueKey('reader'),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reconciliation'),
      ),
      body: Center(
        child: child,
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  mode = 0;
                });
              },
              child: const Text('0'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  mode = 1;
                });
              },
              child: const Text('Value'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  mode = 2;
                });
              },
              child: const Text('Key'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  mode = 3;
                });
              },
              child: const Text('Type'),
            ),
          ],
        ),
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

    print('>>> ValueReader initState');
    print('State: ${identityHashCode(this)}');
  }

  @override
  void didUpdateWidget(covariant ValueReader oldWidget) {
    super.didUpdateWidget(oldWidget);

    print('>>> ValueReader didUpdateWidget');
    print('Old value: ${oldWidget.value}');
    print('New value: ${widget.value}');
  }

  @override
  void dispose() {
    print('>>> ValueReader dispose');
    print('State: ${identityHashCode(this)}');

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('>>> ValueReader build');
    print('Widget: ${identityHashCode(widget)}');
    print('State: ${identityHashCode(this)}');
    print('Context: ${identityHashCode(context)}');

    return Text(
      'ValueReader: ${widget.value}',
    );
  }
}

class AnotherReader extends StatefulWidget {
  const AnotherReader({
    super.key,
  });

  @override
  State<AnotherReader> createState() => _AnotherReaderState();
}

class _AnotherReaderState extends State<AnotherReader> {
  @override
  void initState() {
    super.initState();

    print('>>> AnotherReader initState');
    print('State: ${identityHashCode(this)}');
  }

  @override
  void dispose() {
    print('>>> AnotherReader dispose');
    print('State: ${identityHashCode(this)}');

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('>>> AnotherReader build');
    print('State: ${identityHashCode(this)}');
    print('Context: ${identityHashCode(context)}');

    return const Text('AnotherReader');
  }
}