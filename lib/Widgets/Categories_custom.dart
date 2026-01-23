import 'package:flutter/material.dart';

class Categories extends StatelessWidget {
  const Categories({required this.imagepath, required this.texts,super.key});
  final String texts;
  final String imagepath;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: const Color.fromARGB(255, 208, 202, 202),
            backgroundImage: NetworkImage(imagepath,),
          ),
          SizedBox(height: 10),
          Text(texts)
        ],
      ),
      
    );
  }
}