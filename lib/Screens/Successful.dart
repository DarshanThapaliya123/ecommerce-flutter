import 'package:flutter/material.dart';

class Successful extends StatelessWidget {
  const Successful({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/images/Checkout.png",height: 150,),
            SizedBox(height: 10,),
            Text("Order Placed Successfully",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),
            Text("We'll email you an order confirmation"),
            Text("with details and tracking info"),
            SizedBox(
              height: 30,
            ),
             Padding(
               padding: const EdgeInsets.only(left: 60,right: 60),
               child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(width: 0.3),
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white10
                      ),
                      child: Center(
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Icon(Icons.arrow_right_alt_rounded,color: Colors.white,size: 30,),
                            ),
                            TextButton(onPressed: (){}, child: Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text("View Orders",style: TextStyle(fontSize: 15,color: Colors.black),),
                            ))
                          ],
                        ),
                      ),
                    ),
             ),
             SizedBox(
              height: 10,
             ),
             TextButton(onPressed: (){}, child: Text("Exit",style: TextStyle(color: Colors.lightGreen),))

          ],
        ),
      ),
    );
  }
}