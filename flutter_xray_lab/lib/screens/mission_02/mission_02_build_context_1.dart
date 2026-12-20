import 'package:flutter/material.dart';

class Mission02BuildContext1 extends StatefulWidget {
  const Mission02BuildContext1({super.key});

  @override
  State<Mission02BuildContext1> createState() => _Mission02BuildContextState();
}

class _Mission02BuildContextState extends State<Mission02BuildContext1> {

  @override
  Widget build(BuildContext context) {
    print("========== PAGE BUILD ==========");
    print("Page Context : ${identityHashCode(context)}");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ancestor Lookup"),
      ),
      body: Center(
        child: Builder(
          builder: (builderContext) {
            print(
                "Builder Context : ${identityHashCode(builderContext)}");

            return ElevatedButton(
              onPressed: () {
                print("\n========== BUTTON PRESSED ==========");

                print(
                    "Page Context Hash : ${identityHashCode(context)}");
                print(
                    "Builder Context Hash : ${identityHashCode(
                        builderContext)}");

                final theme = Theme.of(context);
                final media = MediaQuery.of(context);
                final navigator = Navigator.of(context);

                print("Theme Found      : $theme");
                print("MediaQuery Found : $media");
                print("Navigator Found  : $navigator");
              },
              child: const Text("Find Ancestors"),
            );
          },
        ),
      ),
    );
  }
}