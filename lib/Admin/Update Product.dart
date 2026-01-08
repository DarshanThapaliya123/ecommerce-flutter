import 'package:ecommerce/Service/ProductDatabase.dart';
import 'package:flutter/material.dart';

class UpdateProd extends StatelessWidget {
   UpdateProd({
  
  required this.nameController,
  required this.PriceController,
  required this.descriptionController,
  required this.CategoryController,
  required this.SubcategoryController,
  required this.ImageController,
  required this.id,
  super.key,
});

  TextEditingController nameController;
  TextEditingController PriceController;
  TextEditingController descriptionController;
  TextEditingController CategoryController;
  TextEditingController SubcategoryController;
  TextEditingController ImageController;
  String id;

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
      showDialog(context: context, builder: (context){
        return AlertDialog(
          content: SingleChildScrollView(
            child: Column(
                    children: [
            Text("Update data",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.orange),),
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
              Productdatabase().Update(id, nameController.text, PriceController.text, descriptionController.text, CategoryController.text, ImageController.text, SubcategoryController.text);
            }, child: Text("Submit"))
                    ],
                  ),
          ),
        );
      });

    }, icon: Icon(Icons.edit));
  }
}