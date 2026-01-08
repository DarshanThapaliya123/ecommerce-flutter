import 'package:cloud_firestore/cloud_firestore.dart';

class Productdatabase {
  final CollectionReference<Map<String,dynamic>>prod=FirebaseFirestore.instance.collection("Productdetails");
  Future<void>Create(String name,String Price,String description,String Category,String Imageurl,String SubCategory) async{
    await prod.add({
      "Name":name,
      "Price":Price,
      "description":description,
      "Category":Category,
      "Image":Imageurl,
      "SubCategory":SubCategory
    });
  }
  Stream<QuerySnapshot> Readings(){
    return prod.snapshots();
  }
  Future<void> Update (
   String id, String name,String Price,String description,String Category,String Imageurl,String SubCategory
  ){
    return prod.doc(id).update({
      "Name":name,
      "Price":Price,
      "description":description,
      "Category":Category,
      "Image":Imageurl,
      "SubCategory":SubCategory
    });

    

  }
  Future <void> Delete(
    String id
  ){
    return prod.doc(id).delete();
  }

}
