import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int value = 10;

  @override
  Widget build(BuildContext context) {
    debugPrint('>>> MyApp build | value: $value');

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('M6 Part 5'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RenderBoxWidget(
                value: value,
                key: const ValueKey('box'),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    value++;
                  });
                },
                child: const Text('Change Value'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// --------------------------------------------------
// Widget
// --------------------------------------------------

class RenderBoxWidget extends LeafRenderObjectWidget {
  final int value;

  const RenderBoxWidget({
    super.key,
    required this.value,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    final renderObject = MyRenderBox(value);

    debugPrint(
      '>>> createRenderObject | '
          'RenderObject: ${identityHashCode(renderObject)} | '
          'value: $value',
    );

    return renderObject;
  }

  @override
  void updateRenderObject(
      BuildContext context,
      covariant MyRenderBox renderObject,
      ) {
    debugPrint(
      '>>> updateRenderObject | '
          'RenderObject: ${identityHashCode(renderObject)} | '
          'old value: ${renderObject.value} | '
          'new value: $value',
    );

    renderObject.value = value;
  }
}


// --------------------------------------------------
// RenderObject
// --------------------------------------------------

class MyRenderBox extends RenderBox {
  int value;

  MyRenderBox(this.value);

  @override
  void performLayout() {
    size = const Size(150, 100);
  }

  @override
  void paint(
      PaintingContext context,
      Offset offset,
      ) {
    final canvas = context.canvas;

    final paint = Paint();

    canvas.drawRect(
      offset & size,
      paint,
    );
  }
}