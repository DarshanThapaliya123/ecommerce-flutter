
import 'package:ecommerce/Service/ProductDatabase.dart';
import 'package:flutter/material.dart';

class AddProduct extends StatefulWidget {
   AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
  
}
TextEditingController nameController = new TextEditingController();
  TextEditingController descriptionController = new TextEditingController();
  TextEditingController CategoryController = new TextEditingController();
  TextEditingController ImageController = new TextEditingController();
  TextEditingController SubcategoryController = new TextEditingController();
  TextEditingController PriceController = new TextEditingController();

class _AddProductState extends State<AddProduct> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Text("Product details",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.orange),),
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                label: Text("name"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextFormField(
              controller: PriceController,
              decoration: InputDecoration(
                label: Text("Price"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextFormField(
              controller: descriptionController,
              decoration: InputDecoration(
                label: Text("description"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextFormField(
              controller: CategoryController,
              decoration: InputDecoration(
                label: Text("Category"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            ),
          ),
           SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextFormField(
              controller: SubcategoryController,
              decoration: InputDecoration(
                label: Text("Subcategory"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            ),
          ),
           SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextFormField(
              controller: ImageController,
              decoration: InputDecoration(
                label: Text("ImageUrl"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(onPressed: (){
            Productdatabase().Create(nameController.text,PriceController.text, descriptionController.text, CategoryController.text, ImageController.text, SubcategoryController.text);
          }, child: Text("Submit"))
        ],
      ),
    );
  }
}