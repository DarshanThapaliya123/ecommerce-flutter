import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce/Service/UserDetailsdatabase.dart';
import 'package:ecommerce/Widgets/updatedata.dart';
import 'package:flutter/material.dart';

class Readdata extends StatelessWidget {
   Readdata({super.key,required this.AdressController,required this.AgeController,required this.EmailController,required this.ProfileController,required this.nameController});
  TextEditingController nameController;
  TextEditingController AgeController;
  TextEditingController EmailController;
  TextEditingController ProfileController;
  TextEditingController AdressController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:StreamBuilder(stream: Userdetailsdatabase().Readings(), builder: (context,snapshot){
        if(snapshot.hasData){
          List Data = snapshot.data!.docs;
          return ListView.builder(
            itemCount: Data.length,
            scrollDirection: Axis.vertical,
            itemBuilder: (context,index){
              DocumentSnapshot Docs = Data[index];
              String id = Docs.id;
              Map<String,dynamic> map = Docs.data() as Map<String,dynamic>;
              String Name = map["Name"];
              String Age = map["Age"];
              String Email = map["Email"];
              String Imageurl = map["Image"];
              String Address = map["Adress"];
              return Padding(
  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  child: Card(
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    ),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile / Image
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              Imageurl,
              height: 90,
              width: 90,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          // User Info
          Expanded(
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
                const SizedBox(height: 6),
                Text(
                  "Age: $Age",
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  Email,
                  style: const TextStyle(color: Colors.black87),
                ),
                const SizedBox(height: 4),
                Text(
                  Address,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          Update(id:id,AdressController: AdressController, AgeController: AgeController, EmailController: EmailController, ProfileController: ProfileController, nameController: nameController)
        ],
      ),
    ),
  ),
);


           
          }
           
          );
        }
        else{
          return CircularProgressIndicator();
        }
      }) ,
    );
  }
}