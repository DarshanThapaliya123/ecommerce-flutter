import 'package:cloud_firestore/cloud_firestore.dart';

class Categoriesdatabase {
  final CollectionReference<Map<String,dynamic>>prod=FirebaseFirestore.instance.collection("Category details");
  Future<void>Create(String name,String Imageurl) async{
    await prod.add({
      "Name":name,
      "Image":Imageurl,
    });
  }
   Stream<QuerySnapshot> CReadings(){
    return prod.snapshots();
  }
}
