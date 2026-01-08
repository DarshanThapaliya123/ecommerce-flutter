import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce/Service/db.dart';
import 'package:flutter/material.dart';

class Read extends StatelessWidget {
  const Read({super.key});
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:StreamBuilder(stream:Db().Reading()  , builder:(context,snapshot){
        if (snapshot.hasData){
          
         List Data = snapshot.data!.docs;
        return ListView.builder(
          itemCount: Data.length,
          scrollDirection: Axis.vertical,
          itemBuilder:(context,index){ 
            DocumentSnapshot eachDoc = Data[index];

            String id = eachDoc.id;
            Map <String,dynamic> map = eachDoc.data() as Map <String,dynamic> ;
            String Name =map["name"];
            String Age = map[ "age"];
            String Address=map["address"];
            return  Padding(
  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  child: Card(
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.person, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text("Age: $Age"),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.location_on, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  Address,
                  style: const TextStyle(color: Colors.black54),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ),
);



        } ,
        
        
        );

        }
        else {
          return Center(child: CircularProgressIndicator(),);

        }
      })
    );
  }
}