import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce/Service/CategoriesDatabase.dart';
import 'package:ecommerce/Widgets/All.dart';
import 'package:ecommerce/Widgets/Categories_custom.dart';
import 'package:flutter/material.dart';

class AllCategories extends StatelessWidget {
  const AllCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios, color: Colors.white, size: 15),
        title: Text("All Categories", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 5, 81, 7),
        toolbarHeight: 40,
        centerTitle: true,
      ),
      body: StreamBuilder(
                        stream: Categoriesdatabase().CReadings(),
                        builder: (builder, snapshot) {
                          if (snapshot.hasData) {
                            List Data = snapshot.data!.docs;
                            return ListView.builder(
                              
                              itemCount: Data.length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                DocumentSnapshot eachdoc = Data[index];
                                String id = eachdoc.id;
                                Map<String, dynamic> map =
                                    eachdoc.data() as Map<String, dynamic>;
                                String Name = map["Name"];
                                
                                String image = map["Image"];
                              
                                return Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Categories(imagepath: image, texts: Name),
                                );
                              },
                            );
                          } else {
                            return Center(child: CircularProgressIndicator());
                          }
                        },
                      ),
    );
  }
}
