import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var arrnames = ['Raman','Ramunaujan','Rajesh','Ram','Raman','Ramunaujan','Rajesh','Ram','Raman','Ramunaujan','Rajesh','Ram'];
    return Scaffold(
      body:ListView.separated(itemBuilder: (context,index){
        return Text(arrnames[index],style: TextStyle(fontSize: 21,fontWeight: 
        FontWeight.w500),);
      },
       
      separatorBuilder: (context,index){
        return Divider(height: 100,thickness: 1,);
      },
      itemCount: arrnames.length,
      
      ) ,
    );
  }
}