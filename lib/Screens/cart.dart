import 'package:ecommerce/Screens/Empty.dart';
import 'package:flutter/material.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios, color: Colors.white, size: 15),
        title: Text("Cart", style: TextStyle(color: Colors.white)),
        actions: [
          Text("Clear all")
        ],
        backgroundColor: const Color.fromARGB(255, 5, 81, 7),
        toolbarHeight: 40,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            
            height: 130,
            decoration: BoxDecoration(
              
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(17)

            ),
            child: Row(
              children: [
                Image.network("https://media.istockphoto.com/id/1394127446/photo/chocolate-splash-with-chocolate-chips.jpg?s=612x612&w=0&k=20&c=W6friDwh7dyycLjGId-9c5X2a2je5zg-pTBKKPg-eh4="),
                Padding(
                  padding: const EdgeInsets.only(top: 30,left: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Health Delight jem sugar",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                      Text("Free Fruits",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
                      Text("\$75.00",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)
                    ],
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                Column(
                  children: [
                  
                       Padding(
                         padding: const EdgeInsets.only(left: 50),
                         child: Container(
                          height: 15,
                          width: 15,
                          color: Colors.grey,
                          child: Icon(Icons.close,size: 10,),
                                               ),
                       ),
                    
                    SizedBox(
                      height: 80,
                    ),
                    Container(
                      decoration:BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(width: 0.5)
                      ) ,
                      width: 90,
                      height: 30,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Container(
                                                  height: 20,
                                                  width: 20,
                                                  color: Colors.grey,
                                                  child: Center(child: Text("-",style: TextStyle(fontSize: 15),)),
                                                ),
                          ),
                          SizedBox(width: 10,),
                    Text("5",style: TextStyle(fontSize: 15)),
                    SizedBox(width: 10,),
                    Container(
                      height: 20,
                      width: 20,
                      color: Colors.grey,
                      child: Center(child: Text("+",style: TextStyle(fontSize: 15),)),
                    ),


                        ],
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
          SizedBox(height: 10,),
           Container(
            
            height: 130,
            decoration: BoxDecoration(
              
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(17)

            ),
            child: Row(
              children: [
                Image.network("https://m.media-amazon.com/images/I/81ap+We87nL._AC_SL400_.jpg"),
                Padding(
                  padding: const EdgeInsets.only(top: 30,left: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Toy Car Rc Car",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                      Text("Control Car",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
                      Text("\$125.00",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)
                    ],
                  ),
                ),
                SizedBox(
                  width: 50,
                ),
                Column(
                  children: [
                  
                       Padding(
                         padding: const EdgeInsets.only(left: 50),
                         child: Container(
                          height: 15,
                          width: 15,
                          color: Colors.grey,
                          child: Icon(Icons.close,size: 10,),
                                               ),
                       ),
                    
                    SizedBox(
                      height: 80,
                    ),
                    Container(
                      decoration:BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(width: 0.5)
                      ) ,
                      width: 90,
                      height: 30,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Container(
                                                  height: 20,
                                                  width: 20,
                                                  color: Colors.grey,
                                                  child: Center(child: Text("-",style: TextStyle(fontSize: 15),)),
                                                ),
                          ),
                          SizedBox(width: 10,),
                    Text("5",style: TextStyle(fontSize: 15)),
                    SizedBox(width: 10,),
                    Container(
                      height: 20,
                      width: 20,
                      color: Colors.grey,
                      child: Center(child: Text("+",style: TextStyle(fontSize: 15),)),
                    ),


                        ],
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
          SizedBox(height: 10,),
           Container(
            
            height: 130,
            decoration: BoxDecoration(
              
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(17)

            ),
            child: Row(
              children: [
                Image.network("http://grocerybull.com/wp-content/uploads/2023/11/fish_4.png",height: 80,),
                Padding(
                  padding: const EdgeInsets.only(top: 30,left: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Great Value Wild Caught",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                      Text("Flounder",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
                      Text("\$85.00",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)
                    ],
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                Column(
                  children: [
                  
                       Padding(
                         padding: const EdgeInsets.only(left: 50),
                         child: Container(
                          height: 15,
                          width: 15,
                          color: Colors.grey,
                          child: Icon(Icons.close,size: 10,),
                                               ),
                       ),
                    
                    SizedBox(
                      height: 80,
                    ),
                    Container(
                      decoration:BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(width: 0.5)
                      ) ,
                      width: 90,
                      height: 30,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Container(
                                                  height: 20,
                                                  width: 20,
                                                  color: Colors.grey,
                                                  child: Center(child: Text("-",style: TextStyle(fontSize: 15),)),
                                                ),
                          ),
                          SizedBox(width: 10,),
                    Text("5",style: TextStyle(fontSize: 15)),
                    SizedBox(width: 10,),
                    Container(
                      height: 20,
                      width: 20,
                      color: Colors.grey,
                      child: Center(child: Text("+",style: TextStyle(fontSize: 15),)),
                    ),


                        ],
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
          SizedBox(height: 10,),
           Container(
            
            height: 130,
            decoration: BoxDecoration(
              
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(17)

            ),
            child: Row(
              children: [
                Image.network("https://cdn.prod.website-files.com/6262f14dae39249bfba24a56/62ad2374cf4bfa059ba535b2_52016_Dirty_2oz_Maui_Onion_Front.webp"),
                Padding(
                  padding: const EdgeInsets.only(top: 30,left: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Deli Style Potato",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                      Text("chips",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
                      Text("\$75.00",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)
                    ],
                  ),
                ),
                SizedBox(
                  width: 50,
                ),
                Column(
                  children: [
                  
                       Padding(
                         padding: const EdgeInsets.only(left: 50),
                         child: Container(
                          height: 15,
                          width: 15,
                          color: Colors.grey,
                          child: Icon(Icons.close,size: 10,),
                                               ),
                       ),
                    
                    SizedBox(
                      height: 80,
                    ),
                    Container(
                      decoration:BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(width: 0.5)
                      ) ,
                      width: 90,
                      height: 30,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Container(
                                                  height: 20,
                                                  width: 20,
                                                  color: Colors.grey,
                                                  child: Center(child: Text("-",style: TextStyle(fontSize: 15),)),
                                                ),
                          ),
                          SizedBox(width: 10,),
                    Text("5",style: TextStyle(fontSize: 15)),
                    SizedBox(width: 10,),
                    Container(
                      height: 20,
                      width: 20,
                      color: Colors.grey,
                      child: Center(child: Text("+",style: TextStyle(fontSize: 15),)),
                    ),


                        ],
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text("Total Price"),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: Text("\$1600",style: TextStyle(fontWeight: FontWeight.bold),),
              )
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
                  padding: const EdgeInsets.only(left: 50,right: 50),
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: const Color.fromARGB(255, 16, 94, 19)
                    ),
                    child: Center(child: TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Emptycart()));
                      },
                      child: Text("Checkout",style: TextStyle(color:Colors.white),))),
                  ),
                ),
        ],
      ),
      

    );
  }
}