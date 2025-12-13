import 'package:flutter/material.dart';

class Emptycart extends StatelessWidget {
  const Emptycart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset("assets/images/Empty.png",height: 150,),
              SizedBox(height: 10,),
              Text("Your cart is empty",style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              Text("Looks like you havent made"),
              Text("your choice yet"),
            ],
          ),
        ) ,
    );
  }
}