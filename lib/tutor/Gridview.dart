 import 'package:flutter/material.dart';

class Gridview extends StatelessWidget {
  const Gridview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.count(crossAxisCount: 2,
      crossAxisSpacing: 11,
      mainAxisSpacing: 11,
      children: [
        Container(
          color: Colors.orange,
        ),
        Container(
          color: Colors.red,
        ),
        Container(
          color: Colors.pink,
        ),
        Container(
          color: Colors.blue,
        ),
        
        

      ],
      ),
    );
  }
}