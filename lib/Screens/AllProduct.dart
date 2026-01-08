import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce/Admin/Update%20Product.dart';
import 'package:ecommerce/Admin/deleteProduct.dart';
import 'package:ecommerce/Service/ProductDatabase.dart';
import 'package:ecommerce/Widgets/custom_data.dart';
import 'package:flutter/material.dart';

class Allproduct extends StatefulWidget {
  const Allproduct({super.key});

  @override
  State<Allproduct> createState() => _AllproductState();
}

class _AllproductState extends State<Allproduct> {

  
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController subcategoryController = TextEditingController();
  final TextEditingController imageController = TextEditingController();

 
  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    categoryController.dispose();
    subcategoryController.dispose();
    imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            "All Products",
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          Expanded(
            child: StreamBuilder(
              stream: Productdatabase().Readings(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final data = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    DocumentSnapshot doc = data[index];
                    String id = doc.id;
                    final map = doc.data() as Map<String, dynamic>;

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(
                        children: [
                          CustomData(
                            testss: map["Name"],
                            texts: map["Price"],
                            imgsrc: map["Image"],
                          ),

                          
                          Column(
                            children: [
                              UpdateProd(
                                id: id,
                                nameController: nameController,
                                PriceController: priceController,
                                descriptionController: descriptionController,
                                CategoryController: categoryController,
                                SubcategoryController: subcategoryController,
                                ImageController: imageController,
                              ),
                              Deleteproduct(id: id)
                            ],
                          ),
                          
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
