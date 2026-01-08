import 'package:ecommerce/Service/ProductDatabase.dart';
import 'package:flutter/material.dart';

class Deleteproduct extends StatelessWidget {
   Deleteproduct({required this.id,super.key});
  String id;

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
      Productdatabase().Delete(id);

    }, icon: Icon(Icons.delete));
  }
}