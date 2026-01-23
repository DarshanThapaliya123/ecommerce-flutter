import 'package:ecommerce/Service/Splashservices.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  Splashservices splashscreen =Splashservices();
  @override
  void initState(){
    super.initState();
    splashscreen.isLogin(context);
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Splashscreen",style: TextStyle(fontSize: 30),),
      ),
    );
  }
}