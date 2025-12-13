import 'package:ecommerce/Screens/cart.dart';
import 'package:flutter/material.dart';

class Productdetails extends StatelessWidget {
  const Productdetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.arrow_back_ios,size: 20,)),
        actions: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.favorite,color: Colors.red,)),
            SizedBox(
              width: 10,
            ),
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.upload))
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 400,
            child: Image.asset("assets/images/Consoles.png"),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Text("Nintendo Switch,Gray",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7),
                            border: Border.all(color: Colors.grey)
                          ),
                          child: (Row(
                            children: [
                              Icon(Icons.star,color: const Color.fromARGB(255, 94, 164, 221),),
                              Text("4.8"),
                              SizedBox(width: 10,),
                              Text("117 reviews")
                            ],
                          )),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7),
                            border: Border.all(color: Colors.grey)
                          ),
                          child: (Row(
                            children: [
                              Icon(Icons.thumb_up,color: Colors.green,size: 20,),
                              Text("94%"),
                              
                            ],
                          )),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: (Row(
                            children: [
                              Icon(Icons.message,),
                              
                              Text("8"),
                              
                            ],
                          )),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 50),
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey)
                      ),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Main price
                        Text(
                          '£169.00',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                      
                        // Subtext with info icon
                        Row(
                          children: [
                            Text(
                              'from £14 per month',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.info_outline,
                              size: 16,
                              color: Colors.grey[500],
                            ),
                          ],
                        ),
                      ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
  "The Nintendo Switch gaming console is a compact\n"
  "device that can be taken everywhere. This portable super\n"
  "device is also equipped with 2 gamepads. Readmore",style: TextStyle(color: Colors.grey),
),
SizedBox(
  height: 30,
),
Padding(
                  padding: const EdgeInsets.only(left: 30,right: 30),
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: const Color.fromARGB(255, 5, 231, 13)
                    ),
                    child: Center(
                      child: TextButton(
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Cart()));
                        },
                        child: Text("Add to cart",style: TextStyle(color: Colors.white),),),
                    ),
                  ),
                ),
              

                ],
                  
              ),
            ),
          )
        ],
      ),
    );
  }
}