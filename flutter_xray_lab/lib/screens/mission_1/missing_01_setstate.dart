import 'package:flutter/material.dart';

class Missing01SetState extends StatefulWidget {
  const Missing01SetState({super.key});

  @override
  State<Missing01SetState> createState() => _Missing01SetStateState();
}

class _Missing01SetStateState extends State<Missing01SetState> {
  int _counter = 0;
  int buildCount = 0;
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  void initState()
  {
    super.initState();
    print("Init State");
  }

  @override
  void didChangeDependencies()
  {
    super.didChangeDependencies();
    print("didChangeDependencies State");
  }

  @override
  void dispose()
  {
    super.dispose();
    print("dispose State");
  }

  @override
  Widget build(BuildContext context) {
    _counter++;
    print("build State");
    buildCount++;
    print("Build Count : $buildCount");
    print("Context Hashcode: ${context.hashCode}");
    print("Context Type: ${context.runtimeType}");

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Flutter X-Ray Lab")),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text("Counter : $_counter"),
            Text("Build Count : $buildCount"),
            Text("Context Hash : ${identityHashCode(context)}"),
            Text("Context Type : ${context.runtimeType}"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
