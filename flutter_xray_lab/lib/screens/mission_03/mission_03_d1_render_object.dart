import 'package:flutter/material.dart';

class Mission03D1RenderObject extends StatelessWidget {
  const Mission03D1RenderObject({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Icon(Icons.home),
          SizedBox(width: 20,height: 20,),
          Text("Home")
        ],
      ),
    );
  }
}
