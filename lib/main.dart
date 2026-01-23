
import 'package:ecommerce/Admin/Add%20Product.dart';
import 'package:ecommerce/Admin/AddCategories.dart';
import 'package:ecommerce/Authentication/Signup.dart';
import 'package:ecommerce/Authentication/SplashScreen.dart';
import 'package:ecommerce/Screens/AllProduct.dart';
import 'package:ecommerce/Screens/HomeScreen.dart';
import 'package:ecommerce/Screens/Productdetails.dart';
import 'package:ecommerce/Screens/Readdetails.dart';
import 'package:ecommerce/Screens/UserDetails.dart';
import 'package:ecommerce/Screens/Welcome_screen.dart';
import 'package:ecommerce/firebase_options.dart';
import 'package:ecommerce/tutor/Read.dart';
import 'package:ecommerce/tutor/addnewtask.dart';
import 'package:ecommerce/tutor/create.dart';
import 'package:ecommerce/tutor/listview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
     
      home:Splashscreen()
    );
  }
}

