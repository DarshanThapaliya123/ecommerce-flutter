import 'dart:async';
import 'package:ecommerce/Authentication/Loginscreen.dart';
import 'package:flutter/material.dart';
class Splashservices {
  void isLogin(BuildContext context) {
  Timer(const Duration(seconds: 3), () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => Login()),
    );
  });
}

}