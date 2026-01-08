import 'package:cloud_firestore/cloud_firestore.dart';

class Userdetailsdatabase {
  final CollectionReference<Map<String,dynamic>>obj=FirebaseFirestore.instance.collection("User Details");
  Future<void>Create(String name,String age,String Email,String Imageurl,String Address) async{
    await obj.add({
      "Name":name,
      "Age":age,
      "Email":Email,
      "Image":Imageurl,
      "Adress":Address
    });
  }
  //read
  Stream<QuerySnapshot> Readings(){
    return obj.snapshots();
  }
  //for update
  Future<void> Update (
    String id,String name,String age,String Email,String Imageurl,String Address
  ){
    return obj.doc(id).update({
      "Name":name,
      "Age":age,
      "Email":Email,
      "Image":Imageurl,
      "Adress":Address
    });

    

  }
}
