import 'package:ecommerce/Service/CategoriesDatabase.dart';
import 'package:flutter/material.dart';

class Addcategories extends StatefulWidget {
  const Addcategories({super.key});

  @override
  State<Addcategories> createState() => _AddcategoriesState();
}
TextEditingController nameController = new TextEditingController();
TextEditingController ImageController = new TextEditingController();

class _AddcategoriesState extends State<Addcategories> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Text("Add Categories",style: TextStyle(color: Colors.orange,fontSize: 34),)),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                label: Text("Enter ur categories"),
                border:OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextFormField(
              controller: ImageController,
            
              decoration: InputDecoration(
                hint: Text("Add image"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)
                )
              ),
              
            ),
          ),
          ElevatedButton(onPressed: (){
            Categoriesdatabase().Create(nameController.text, ImageController.text);
          }, child: Text("Submit"))
        ],
      ),
    );
  }
}