import 'package:ecommerce/Screens/Productdetails.dart';
import 'package:flutter/material.dart';

class CustomData extends StatelessWidget {
  const CustomData({
    required this.testss,
    required this.imgsrc,
    required this.texts,
    super.key,
  });
  final String imgsrc;
  final String texts;
  final String testss;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 150,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 221, 208, 208),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Image.asset(imgsrc,height: 146,),
        ),
        GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>Productdetails()));
          },
          child: Text(texts)),
        Text(testss),
      ],
    );
  }
}
