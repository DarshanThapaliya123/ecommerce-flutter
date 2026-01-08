import 'package:ecommerce/Screens/cart.dart';
import 'package:ecommerce/Service/ProductDatabase.dart';
import 'package:ecommerce/tutor/listview.dart';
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
      body: StreamBuilder(stream: Productdatabase().Readings(), builder: (context,snapshot){
        if(snapshot.hasData){
          return const Center(child: CircularProgressIndicator());
        }
        final data = snapshot.data!.docs;
        return Listview(
          
        );
      })
    );
  }
}