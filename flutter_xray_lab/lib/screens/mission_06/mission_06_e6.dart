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
  bool useAnotherWidget = false;

  @override
  Widget build(BuildContext context) {
    debugPrint(
      '>>> MyApp build | useAnotherWidget: $useAnotherWidget',
    );

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('M6 Part 5 - Task 3'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (useAnotherWidget)
                AnotherRenderBoxWidget(
                  key: const ValueKey('box'),
                )
              else
                RenderBoxWidget(
                  key: const ValueKey('box'),
                ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    useAnotherWidget = !useAnotherWidget;
                  });
                },
                child: const Text('Switch Widget Type'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// ==================================================
// Widget 1
// ==================================================

class RenderBoxWidget extends LeafRenderObjectWidget {
  const RenderBoxWidget({
    super.key,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    final renderObject = MyRenderBox();

    debugPrint(
      '>>> RenderBoxWidget.createRenderObject | '
          'RenderObject: ${identityHashCode(renderObject)}',
    );

    return renderObject;
  }

  @override
  void updateRenderObject(
      BuildContext context,
      covariant MyRenderBox renderObject,
      ) {
    debugPrint(
      '>>> RenderBoxWidget.updateRenderObject | '
          'RenderObject: ${identityHashCode(renderObject)}',
    );
  }
}


// ==================================================
// Widget 2
// ==================================================

class AnotherRenderBoxWidget extends LeafRenderObjectWidget {
  const AnotherRenderBoxWidget({
    super.key,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    final renderObject = AnotherRenderBox();

    debugPrint(
      '>>> AnotherRenderBoxWidget.createRenderObject | '
          'RenderObject: ${identityHashCode(renderObject)}',
    );

    return renderObject;
  }

  @override
  void updateRenderObject(
      BuildContext context,
      covariant AnotherRenderBox renderObject,
      ) {
    debugPrint(
      '>>> AnotherRenderBoxWidget.updateRenderObject | '
          'RenderObject: ${identityHashCode(renderObject)}',
    );
  }
}


// ==================================================
// RenderObject 1
// ==================================================

class MyRenderBox extends RenderBox {
  @override
  void performLayout() {
    size = const Size(150, 100);
  }

  @override
  void paint(
      PaintingContext context,
      Offset offset,
      ) {
    final paint = Paint();

    context.canvas.drawRect(
      offset & size,
      paint,
    );
  }
}


// ==================================================
// RenderObject 2
// ==================================================

class AnotherRenderBox extends RenderBox {
  @override
  void performLayout() {
    size = const Size(200, 120);
  }

  @override
  void paint(
      PaintingContext context,
      Offset offset,
      ) {
    final paint = Paint();

    context.canvas.drawCircle(
      offset + Offset(size.width / 2, size.height / 2),
      50,
      paint,
    );
  }
}