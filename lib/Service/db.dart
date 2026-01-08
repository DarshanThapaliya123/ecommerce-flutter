import 'package:cloud_firestore/cloud_firestore.dart';

class Db {
  final CollectionReference<Map<String, dynamic>> obj =
      FirebaseFirestore.instance.collection("CRUD");

  Future<void> create(String name, String age, String address) async {
    await obj.add({
      "name": name,
      "age": age,
      "address": address,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }
  // Read
  Stream<QuerySnapshot>Reading (){
    return obj.snapshots();
  }  
}
