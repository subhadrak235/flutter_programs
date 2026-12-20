import 'package:flutter/material.dart';

class Mission02ElementTree extends StatelessWidget {
  const Mission02ElementTree({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          title: const Text("Element Tree"),
        ),
        body: Center(
          child: Builder(
            builder: (builderContext) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Hello Flutter"),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(builderContext).showSnackBar(
                        const SnackBar(
                          content: Text("Hello"),
                        ),
                      );
                    },
                    child: const Text("Click"),
                  ),
                ],
              );
            },
          ),
        ),
      );
  }
}