import 'package:flutter/material.dart';

class Mission02BuildContext2 extends StatefulWidget {
  const Mission02BuildContext2({super.key});

  @override
  State<Mission02BuildContext2> createState() => _Mission02BuildContextState();
}

class _Mission02BuildContextState extends State<Mission02BuildContext2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scaffold Test")),
      body: Center(
        child: Builder(
          builder: (buildContext) {
            return ElevatedButton(
              onPressed: () {
                //Prints error as it doesn't have Scaffold widget context yet
               // final scaffold = Scaffold.of(context);
                final scaffold = Scaffold.of(buildContext);
                print(scaffold);
              },
              child: const Text("Find Scaffold"),
            );
          },
        ),
      ),
    );
  }
}
