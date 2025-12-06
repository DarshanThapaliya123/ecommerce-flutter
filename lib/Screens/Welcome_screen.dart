import 'package:ecommerce/Authentication/Signin.dart';
import 'package:ecommerce/Authentication/Signup.dart';
import 'package:ecommerce/Widgets/Custom_Button.dart';
import 'package:ecommerce/Widgets/Custom_Scafold.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScafold
    (
      child: Column(
        children: [
          Flexible(
            flex: 8,
            child: Container( 
            padding: EdgeInsets.symmetric(
              horizontal: 40,
              vertical: 0
            ),
            child: Center(child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Welcome Back\n',
                    style: TextStyle(
                      fontSize: 40.0,
                      fontWeight: FontWeight.w600
                    )
                  ),
                  TextSpan(
                    text: '\nEnter personal details to your employee account',
                    style: TextStyle(
                      fontSize: 20.0,
                      
                    )
                  )
                ]
              ),)),
          )),
          Flexible(
            flex: 1,
            child: Align(
              alignment: AlignmentGeometry.bottomRight,
              child: Row(
                children: [
                  Expanded(
                    child: WelcomeButton(
                      buttonText: "Signin",
                      onTap: SigninScreen(),
                      color: Colors.transparent,
                      textcolor: Colors.white,
                      
                    ),
                  ),
                  Expanded(
                    child: WelcomeButton(
                      buttonText: "Signup",
                      onTap: SignupScreen(),
                      color: Colors.white,
                      textcolor: Colors.red,
                    ),
                  ),
                  
                ],
              ),
            ),
          ),
        ],
      )
    );
  }
}