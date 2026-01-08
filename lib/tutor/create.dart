import 'package:ecommerce/Service/db.dart';
import 'package:flutter/material.dart';

class Create extends StatefulWidget {
   Create({super.key});

  @override
  State<Create> createState() => _CreateState();
}

class _CreateState extends State<Create> {
  TextEditingController nameController = TextEditingController();

  TextEditingController ageController = TextEditingController();

  TextEditingController addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("CRUD",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.orange),),
              Text("Operations",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.blue ),)
            ],
          ),
          TextFormField(
            controller: nameController,
                decoration: InputDecoration(
                  label: Text("Name"),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
      
                ),
          ),
          SizedBox(
            height: 20,
          ),
          TextFormField(
            controller: ageController,
                decoration: InputDecoration(
                  label: Text("Age"),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
      
                ),
          ),
           SizedBox(
            height: 20,
          ),
          TextFormField(
            controller: addressController,
                decoration: InputDecoration(
                  label: Text("Address"),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
      
                ),
          ),
          ElevatedButton(onPressed: (){
            Db().create(nameController.text, ageController.text, addressController.text);
          }, child: Text("Submit"))
        ],
      ),
    ),
    );
  }
}