import 'package:ecommerce/tutor/employee.dart';
import 'package:flutter/material.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Employee()));
      },child: Icon(Icons.add),),
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Flutter",style: TextStyle(color: Colors.blue,fontSize: 23,fontWeight: FontWeight.bold),),
            Text("Flutter",style: TextStyle(color: Colors.orange,fontSize: 23,fontWeight: FontWeight.bold),),

          ],
        ),
      ),
      body: Container(
        margin: EdgeInsets.only(left: 20,right: 20,top: 30),
        child: Column(
          children: [
              Container(
                padding: EdgeInsets.all(20),
                width:MediaQuery.of(context).size.width ,
                decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Name : Shivam Gupta",style: TextStyle(color: Colors.blue,fontSize: 20),),
                    Text("Age : 23",style: TextStyle(color: Colors.blue,fontSize: 20),),
                    Text("Location : India",style: TextStyle(color: Colors.blue,fontSize: 20),),
                  ],
                ),
              )
          ],
        ),
      ),
    );
  }
}