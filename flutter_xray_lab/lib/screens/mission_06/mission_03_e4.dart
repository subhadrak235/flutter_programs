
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
  final GlobalKey<_ValueReaderState> readerKey =
  GlobalKey<_ValueReaderState>();

  bool moveReader = false;
  bool showReader = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('M6 Task 3'),
        ),
        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      moveReader = !moveReader;
                    });
                  },
                  child: Text(
                    moveReader ? 'Move to A' : 'Move to B',
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      showReader = !showReader;
                    });
                  },
                  child: Text(
                    showReader ? 'Remove' : 'Add',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text(
                            'LOCATION A',
                            style: TextStyle(fontSize: 20),
                          ),

                          if (showReader && !moveReader)
                            ValueReader(key: readerKey),
                        ],
                      ),
                    ),
                  ),

                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text(
                            'LOCATION B',
                            style: TextStyle(fontSize: 20),
                          ),

                          if (showReader && moveReader)
                            ValueReader(key: readerKey),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ValueReader extends StatefulWidget {
  const ValueReader({
    super.key,
  });

  @override
  State<ValueReader> createState() => _ValueReaderState();
}

class _ValueReaderState extends State<ValueReader> {
  @override
  void initState() {
    super.initState();

    debugPrint(
      '>>> initState | '
          'State: ${identityHashCode(this)}',
    );
  }

  @override
  void activate() {
    super.activate();

    debugPrint(
      '>>> activate | '
          'State: ${identityHashCode(this)}',
    );
  }

  @override
  void deactivate() {
    debugPrint(
      '>>> deactivate | '
          'State: ${identityHashCode(this)}',
    );

    super.deactivate();
  }

  @override
  void dispose() {
    debugPrint(
      '>>> dispose | '
          'State: ${identityHashCode(this)}',
    );

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint(
      '>>> build | '
          'State: ${identityHashCode(this)}',
    );

    return Container(
      padding: const EdgeInsets.all(15),
      child: Text(
        'ValueReader\nState: ${identityHashCode(this)}',
        textAlign: TextAlign.center,
      ),
    );
  }
}